%Matlab Script to generate colormap images for documentation

%Create the image
Z = [0:1e3];
contourf([Z;Z], 'edgecolor','none')
pbaspect([20,1,1]);
axis off
set(gca,'position',[0 0 1 1],'units','normalized')

%warm
Datamaster.colormap('warm')
saveas(gcf, 'colormap\warm', 'png')

%night
Datamaster.colormap('night')
saveas(gcf, 'colormap\night', 'png')

%cool
Datamaster.colormap('cool')
saveas(gcf, 'colormap\cool', 'png')