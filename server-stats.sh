show_cpu() {
        echo "CPU Usage:"
        top -bn1 | grep "Cpu(s)"
}
show_memory() {
        echo "Memory Usage:"
        free -h
}
show_disk() {
        echo "Disk Usage:"
        df -h
}
show_top_5_cpu_processes() {
    echo "Top 5 CPU Processes:"
    ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -n 6
}
show_top_5_memory_processes() {
    echo "Top 5 Memory Processes:"
    ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%mem | head -n 6
}

show_cpu
show_memory
show_disk
show_top_5_cpu_processes
show_top_5_memory_processes