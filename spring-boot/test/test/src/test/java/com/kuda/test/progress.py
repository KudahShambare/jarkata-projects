import os
from rich.console import Console
from rich.panel import Panel
from rich.progress import Progress, BarColumn, TextColumn
from rich.table import Table


def printTable(total,completed):

    console = Console()
    remaining = total - completed
    percentage = completed / total * 100

    # Header
    console.print(
        Panel.fit(
            "[bold cyan]📚 PROJECT PROGRESS DASHBOARD[/bold cyan]",
            border_style="cyan"
        )
    )

    # Progress
    with Progress(
        TextColumn("[bold green]Progress"),
        BarColumn(bar_width=40),
        TextColumn("[bold yellow]{task.percentage:>5.1f}%"),
        console=console
    ) as progress:

        task = progress.add_task("Learning", total=total)
        progress.update(task, completed=completed)

    # Statistics table
    table = Table(title="Project Completion Statistics", border_style="blue")

    table.add_column("Metric", style="cyan")
    table.add_column("Value", justify="right", style="bold green")

    table.add_row("Total tasks", str(total))
    table.add_row("Completed", str(completed))
    table.add_row("Remaining", str(remaining))
    table.add_row("Completion rate", f"{percentage:.1f}%")

    console.print(table)



folder = os.path.dirname(os.path.abspath(__file__))
while folder != os.path.dirname(folder):  # stop at drive root
    candidate = os.path.join(folder, "learning-guide.md")
    if os.path.exists(candidate):
        with open(candidate, "r", encoding="utf-8") as f:
            
            ## read file to be an array 
            arr = f.read().split("\n")

            ## trom the first 8 lines

            arr = arr[9:]

            tasks = []

            for line in arr:

                line_arr = line.split()
                if(len(line_arr) != 0):
                    if line.startswith("- [ ]") or line.startswith("- [x]"):
                        tasks.append(line)
               
            
            print(len(tasks))

            ## seperate completed task from incomplete

            completed_rate = 0

            for task in tasks:

                if(task.startswith("- [x]")):
                    completed_rate = completed_rate + 1
            

            printTable(len(tasks),completed_rate)



        break
    folder = os.path.dirname(folder)
else:
    print("File not found anywhere above the script")







