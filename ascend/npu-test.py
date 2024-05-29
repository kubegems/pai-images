import torch
import torch_npu
import torch.nn as nn
import torch.optim as optim
from torch.utils.data import DataLoader, TensorDataset
import time

# 确认使用Ascend设备
device = torch.device("npu" if torch.npu.is_available() else "cpu")
print(f"Using device: {device}")

# 定义一个超大的神经网络
class HugeNet(nn.Module):
    def __init__(self):
        super(HugeNet, self).__init__()
        self.fc1 = nn.Linear(784, 16384)
        self.fc2 = nn.Linear(16384, 16384)
        self.fc3 = nn.Linear(16384, 16384)
        self.fc4 = nn.Linear(16384, 16384)
        self.fc5 = nn.Linear(16384, 16384)
        self.fc6 = nn.Linear(16384, 16384)
        self.fc7 = nn.Linear(16384, 16384)
        self.fc8 = nn.Linear(16384, 16384)
        self.fc9 = nn.Linear(16384, 10)
        self.relu = nn.ReLU()
    
    def forward(self, x):
        x = self.relu(self.fc1(x))
        x = self.relu(self.fc2(x))
        x = self.relu(self.fc3(x))
        x = self.relu(self.fc4(x))
        x = self.relu(self.fc5(x))
        x = self.relu(self.fc6(x))
        x = self.relu(self.fc7(x))
        x = self.relu(self.fc8(x))
        x = self.fc9(x)
        return x

# 创建数据
batch_size = 8192
input_size = 784
output_size = 10
num_samples = 5000000  # 大量样本以占用显存，50G左右

x = torch.randn(num_samples, input_size).to(device)
y = torch.randint(0, output_size, (num_samples,)).to(device)

dataset = TensorDataset(x, y)
dataloader = DataLoader(dataset, batch_size=batch_size, shuffle=True)

# 初始化网络和优化器
model = HugeNet().to(device)
criterion = nn.CrossEntropyLoss()
optimizer = optim.SGD(model.parameters(), lr=0.01)

# 使用混合精度训练
scaler = torch.cuda.amp.GradScaler()

# 性能测试
total_duration = 1 * 60  # 1分钟
start_time = time.time()

epoch = 0
while True:
    epoch_start_time = time.time()
    running_loss = 0.0
    for i, (inputs, labels) in enumerate(dataloader):
        optimizer.zero_grad()
        
        # 混合精度前向和反向传播
        with torch.cuda.amp.autocast():
            outputs = model(inputs)
            loss = criterion(outputs, labels)
        
        scaler.scale(loss).backward()
        scaler.step(optimizer)
        scaler.update()
        
        running_loss += loss.item()
    
    epoch_end_time = time.time()
    epoch_time = epoch_end_time - epoch_start_time
    print(f"Epoch {epoch+1}, Loss: {running_loss/len(dataloader)}, Time: {epoch_time:.2f}s")
    
    epoch += 1
    if epoch_end_time - start_time >= total_duration:
        break

print("Finished Training")

# 生成报告
report = {
    "Total Epochs": epoch,
    "Total Time (seconds)": epoch_end_time - start_time,
    "Average Epoch Time (seconds)": (epoch_end_time - start_time) / epoch,
    "Final Loss": running_loss / len(dataloader)
}

print("\nPerformance Report:")
for key, value in report.items():
    print(f"{key}: {value}")
