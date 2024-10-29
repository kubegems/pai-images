# Configuration file for jupyter-notebook.
import os
os.environ['PATH'] = '/root/anaconda3/bin/:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin'
c = get_config()  #noqa
c.NotebookApp.terminado_settings={'shell_command': ['/bin/bash']}