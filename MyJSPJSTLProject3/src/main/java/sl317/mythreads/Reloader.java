package sl317.mythreads;
import sl317.myclasses.Data;


public class Reloader implements Runnable{
	
	Data d;
	
	
	public Reloader(Data d)
	{
		this.d=d;
	}
	@Override
	public void run()
	{
		synchronized(d)
		{
		d.reload();
		}
	}
	
	}
