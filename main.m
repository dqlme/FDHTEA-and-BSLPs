clear all
runs=1;
N_function=29; %测试函数(以前：1-14，以后：15-22, 另一组：23-30 31-34)
for maxnum = [2,4,6,8,10,15]
    for i=29:N_function
        IGDx=[];IGDf=[];CR=[];PSP=[];IGDXN=[];IGDN=[];%记录评价指标
        time=[];%记录运行时间
        time = [time;datestr(now)];%当前时间
        global fname;
        for run=1:runs
            %% Add path
            addpath(genpath('function/'));
            addpath(genpath('TruePSPFdata/'));
            addpath(genpath('Indicator_calculation/'));
            switch i %switch语句
                case 1
                    fname='MMF1';  % function name（函数名）
                    n_obj=2;
                    n_var=2;
                    xl=[1 -1];     % the low bounds of the decision variables（决策空间的下届）
                    xu=[3 1];      % the up bounds of the decision variables（决策空间的上界）
                    repoint=[2,2]; % reference point used to calculate the Hypervolume
                    load('MMF1truePSPF.mat');%将mat文件中的变量直接加载进matlab中
                    PS_number=2;  %真实preto集的个数
                case 2
                    fname='MMF1_z';  % function name
                    n_obj=2;
                    n_var=2;
                    xl=[1 -1];     % the low bounds of the decision variables
                    xu=[3 1];      % the up bounds of the decision variables
                    load('MMF1_z_Reference_PSPF_data.mat');
                    repoint=[1.1,1.1];
                case 3
                    fname='MMF1_e';  % function name
                    n_obj=2;       % the dimensions of the decision space
                    n_var=2;       % the dimensions of the objective space
                    xl=[1 -20];     % the low bounds of the decision variables
                    xu=[3 20];      % the up bounds of the decision variables
                    load('MMF1_e_Reference_PSPF_data.mat');
                    repoint=[1.1,1.1];
                case 4
                    fname='MMF2';
                    n_obj=2;
                    n_var=2;
                    xl=[0 0];
                    xu=[1 2];
                    repoint=[2,2];
                    load('MMF2truePSPF.mat');
                    PS_number=2;
                case 5
                    fname='MMF3';
                    n_obj=2;
                    n_var=2;
                    xl=[0 0];
                    xu=[1 1.5];
                    repoint=[2,2];
                    load('MMF3truePSPF.mat');
                    PS_number=2;
                case 6
                    fname='MMF4';
                    n_obj=2;
                    n_var=2;
                    xl=[-1 0];
                    xu=[1 2];
                    repoint=[2,2];
                    load('MMF4truePSPF.mat');
                    PS_number=4;
                case 7
                    fname='MMF5';
                    n_obj=2;
                    n_var=2;
                    xl=[1 -1];
                    xu=[3 3];
                    repoint=[2,2];
                    load('MMF5truePSPF.mat');
                    PS_number=4;
                case 8
                    fname='MMF6';
                    n_obj=2;
                    n_var=2;
                    xl=[1 -1];
                    xu=[3 2];
                    repoint=[2,2];
                    load('MMF6truePSPF.mat');
                    PS_number=4;
                case 9
                    fname='MMF7';
                    n_obj=2;
                    n_var=2;
                    xl=[1 -1];
                    xu=[3 1];
                    repoint=[2,2];
                    load('MMF7truePSPF.mat');
                    PS_number=2;
                case 10
                    fname='MMF8';
                    n_obj=2;
                    n_var=2;
                    xl=[-pi 0];
                    xu=[pi 9];
                    repoint=[2,2];
                    load('MMF8truePSPF.mat');
                    PS_number=4;
                case 11
                    fname='MMF9';
                    n_obj=2;
                    n_var=2;
                    xl=[0.1 0.1];
                    xu=[1.1 1.1];
                    load('MMF9_Reference_PSPF_data.mat');
                    repoint=[1.21,11];
                case 12
                    fname='MMF14';
                    n_obj=3;
                    n_var=3;
                    xl=[0 0 0];
                    xu=[1 1 1];
                    load('MMF14_Reference_PSPF_data.mat');
                    repoint=[2.2,2.2,2.2];
                case 13
                    fname='MMF14_a';
                    n_obj=3;
                    n_var=3;
                    xl=[0 0 0];
                    xu=[1 1 1];
                    load('MMF14_a_Reference_PSPF_data.mat');
                    repoint=[2.2,2.2,2.2];
                case 14
                    fname='SYM_PART_simple';
                    n_obj=2;
                    n_var=2;
                    xl=[-20 -20];
                    xu=[20 20];
                    repoint=[2,2];
                    load('SYM_PART_simple_turePSPF.mat');
                    PS_number=9;
                case 15
                    fname='SYM_PART_rotated';
                    n_obj=2;
                    n_var=2;
                    xl=[-20 -20];
                    xu=[20 20];
                    repoint=[2,2];
                    load('SYM_PART_rotatedtruePSPF.mat');
                    PS_number=9;
                case 16
                    fname='Omni_test';
                    n_obj=2;
                    n_var=3;
                    xl=[0 0 0];
                    xu=[6 6 6];
                    repoint=[5,5];
                    load('Omni_testtruePSPF.mat');
                    PS_number=27;
                case 17
                    fname='IDMPM2T1';
                    n_obj=2;
                    n_var=2;
                    xl=[-1 -1];
                    xu=[1 1];
                    load('IDMPM2T1Reference.mat');
                    repoint=[1,1];
                case 18
                    fname='IDMPM2T2';
                    n_obj=2;
                    n_var=2;
                    xl=[-1 -1];
                    xu=[1 1];
                    load('IDMPM2T2Reference.mat');
                    repoint=[1,1];
                case 19
                    fname='IDMPM2T3';
                    n_obj=2;
                    n_var=2;
                    xl=[-1 -1];
                    xu=[1 1];
                    load('IDMPM2T3Reference.mat');
                    repoint=[1,1];
                case 20
                    fname='IDMPM2T4';
                    n_obj=2;
                    n_var=2;
                    xl=[-1 -1];
                    xu=[1 1];
                    load('IDMPM2T4Reference.mat');
                    repoint=[1,1];
                case 21
                    fname='IDMPM3T1';
                    n_obj=3;
                    n_var=3;
                    xl=[-1,-1,-1];
                    xu=[1,1,1];
                    load('IDMPM3T1Reference.mat');
                    repoint=[1,1,1];
                    %repoint=[1,1];
                case 22
                    fname='IDMPM3T2';
                    n_obj=3;
                    n_var=3;
                    xl=[-1,-1,-1];
                    xu=[1,1,1];
                    load('IDMPM3T2Reference.mat');
                    repoint=[1,1,1];
                    %repoint=[1,1];
                case 23
                    fname='IDMPM3T3';
                    n_obj=3;
                    n_var=3;
                    xl=[-1,-1,-1];
                    xu=[1,1,1];
                    load('IDMPM3T3Reference.mat');
                    repoint=[1,1,1];
                case 24
                    fname='IDMPM3T4';
                    n_obj=3;
                    n_var=3;
                    xl=[-1,-1,-1];
                    xu=[1,1,1];
                    load('IDMPM3T4Reference.mat');
                    repoint=[1,1,1];
                case 25
                    fname='IDMPM4T1';
                    n_obj=4;
                    n_var=4;
                    xl=[-1,-1,-1,-1];
                    xu=[1,1,1,1];
                    load('IDMPM4T1Reference.mat');
                    repoint=[1,1,1,1];
                    %repoint=[1,1];
                case 26
                    fname='IDMPM4T2';
                    n_obj=4;
                    n_var=4;
                    xl=[-1,-1,-1,-1];
                    xu=[1,1,1,1];
                    load('IDMPM4T2Reference.mat');
                    repoint=[1,1,1,1];
                    %repoint=[1,1];
                case 27
                    fname='IDMPM4T3';
                    n_obj=4;
                    n_var=4;
                    xl=[-1,-1,-1,-1];
                    xu=[1,1,1,1];
                    load('IDMPM4T3Reference.mat');
                    repoint=[1,1,1,1];
                case 28
                    fname='IDMPM4T4';
                    n_obj=4;
                    n_var=4;
                    xl=[-1,-1,-1,-1];
                    xu=[1,1,1,1];
                    load('IDMPM4T4Reference.mat');
                    repoint=[1,1,1,1];
                case 29
                    fname='MMMOP1A';
                    n_obj=2;
                    n_var=3;
                    xl=[0,0,0];
                    xu=[1,1,1];
                    load('MMMOP1A_PFPS.mat');
                case 30
                    fname='MMMOP1B';
                    n_obj=3;
                    n_var=7;
                    xl=[0,0,0,0,0,0,0];
                    xu=[1,1,1,1,1,1,1];
                    load('MMMOP1B_PFPS.mat');
                case 31
                    fname='MMMOP2A';
                    n_obj=2;
                    n_var=3;
                    xl=[0,0,0];
                    xu=[1,1,1];
                    load('MMMOP2A_PFPS.mat');
                case 32
                    fname='MMMOP2B';
                    n_obj=3;
                    n_var=7;
                    xl=[0,0,0,0,0,0,0];
                    xu=[1,1,1,1,1,1,1];
                    load('MMMOP2B_PFPS.mat');
                case 33
                    fname='MMMOP3A';
                    n_obj=2;
                    n_var=2;
                    xl=[0,0];
                    xu=[1,1];
                    load('MMMOP3A_PFPS.mat');
                case 34
                    fname='MMMOP3B';
                    n_obj=3;
                    n_var=7;
                    xl=[0,0,0,0,0,0,0];
                    xu=[1,1,1,1,1,1,1];
                    load('MMMOP3B_PFPS.mat');
                case 35
                    fname='MMMOP3C';
                    n_obj=2;
                    n_var=6;
                    xl=[0,0,0,0,0,0];
                    xu=[1,1,1,1,1,1];
                    load('MMMOP3C_PFPS.mat');
                case 36
                    fname='MMMOP3D';
                    n_obj=3;
                    n_var=7;
                    xl=[0,0,0,0,0,0,0];
                    xu=[1,1,1,1,1,1,1];
                    load('MMMOP3D_PFPS.mat');
                case 37
                    fname='MMMOP4A';
                    n_obj=2;
                    n_var=2;
                    xl=[0,0];
                    xu=[1,1];
                    load('MMMOP4A_PFPS.mat');
                case 38
                    fname='MMMOP4B';
                    n_obj=3;
                    n_var=7;
                    xl=[0,0,0,0,0,0,0];
                    xu=[1,1,1,1,1,1,1];
                    load('MMMOP4B_PFPS.mat');
                case 39
                    fname='MMMOP4C';
                    n_obj=2;
                    n_var=6;
                    xl=[0,0,0,0,0,0];
                    xu=[1,1,1,1,1,1];
                    load('MMMOP4C_PFPS.mat');
                case 40
                    fname='MMMOP4D';
                    n_obj=3;
                    n_var=7;
                    xl=[0,0,0,0,0,0,0];
                    xu=[1,1,1,1,1,1,1];
                    load('MMMOP4D_PFPS.mat');
                case 41
                    fname='MMMOP5A';
                    n_obj=2;
                    n_var=2;
                    xl=[0,0];
                    xu=[1,1];
                    load('MMMOP5A_PFPS.mat');
                case 42
                    fname='MMMOP5B';
                    n_obj=3;
                    n_var=7;
                    xl=[0,0,0,0,0,0,0];
                    xu=[1,1,1,1,1,1,1];
                    load('MMMOP5B_PFPS.mat');
                case 43
                    fname='MMMOP5C';
                    n_obj=2;
                    n_var=6;
                    xl=[0,0,0,0,0,0];
                    xu=[1,1,1,1,1,1];
                    load('MMMOP5C_PFPS.mat');
                case 44
                    fname='MMMOP5D';
                    n_obj=3;
                    n_var=7;
                    xl=[0,0,0,0,0,0,0];
                    xu=[1,1,1,1,1,1,1];
                    load('MMMOP5D_PFPS.mat');
                case 45
                    fname='MMMOP6A';
                    n_obj=2;
                    n_var=2;
                    xl=[0,0];
                    xu=[1,1];
                    load('MMMOP6A_PFPS.mat');
                case 46
                    fname='MMMOP6B';
                    n_obj=3;
                    n_var=4;
                    xl=[0,0,0,0];
                    xu=[1,1,1,1];
                    load('MMMOP6B_PFPS.mat');
                case 47
                    fname='MMMOP6C';
                    n_obj=2;
                    n_var=4;
                    xl=[0,0,0,0];
                    xu=[1,1,1,1];
                    load('MMMOP6C_PFPS.mat');
                case 48
                    fname='MMMOP6D';
                    n_obj=3;
                    n_var=5;
                    xl=[0,0,0,0,0];
                    xu=[1,1,1,1,1];
                    load('MMMOP6D_PFPS.mat');
                case 49
                    fname='BSLP1';
                    n_obj=3;
                    n_var=2;
                    xl=[0,0];
                    xu=[100,100];
                    load('BSLP1_truePSPF.mat');
                case 50
                    fname='BSLP2';
                    n_obj=3;
                    n_var=2;
                    xl=[0,0];
                    xu=[100,100];
                    load('BSLP2_truePSPF.mat');
                case 51
                    fname='BSLP3';
                    n_obj=4;
                    n_var=3;
                    xl=[0,0,0];
                    xu=[100,100,10];
                    load('BSLP3_truePSPF.mat');
                case 52
                    fname='BSLP4';
                    n_obj=4;
                    n_var=3;
                    xl=[0,0,0];
                    xu=[100,100,10];
                    load('BSLP4_truePSPF.mat');
            end
            fprintf('Running test function: %s \n', fname);
            run
            %%%%初始化%%%%%
            Popsize=200*n_var;
            maxFEx=10000*n_var;
            FEx=0;
            [chrom,obj,FEx]=Init(Popsize,n_var,n_obj,fname,xl,xu,FEx);
            CArc=pop_class(chrom,obj);
            D1=-Crowding(CArc.decs);
            [chrom,obj,FEx]=Init(Popsize,n_var,n_obj,fname,xl,xu,FEx);
            DArc=pop_class(chrom,obj);
            Fit=Dominated(DArc);
            Fit = (Fit - min(Fit)) / (max(Fit) - min(Fit));
            D2 = -Crowding(DArc.decs);
            while FEx<maxFEx
                FEx
                MatingPool2 = TournamentSelection(2,DArc.length/2,Fit,D2);
                DO=OperatorGA(DArc.sort_index(MatingPool2),xl,xu);
                [DO, FEx]=evaluation(DO, FEx, fname, n_var, n_obj);

                MatingPool1 = TournamentSelection(2,CArc.length/2,D1);
                CO=OperatorGA(CArc.sort_index(MatingPool1),xl,xu);
                [CO, FEx]=evaluation(CO, FEx, fname, n_var, n_obj);

                PO=CO.com_pop(DO);
                %更新收敛性存档
                CArc=UpdateConvergenceArchive(CArc.com_pop(PO),Popsize);
                D1=-Crowding(CArc.decs);
                %更新多样性性存档
                DArc=UpdateDiversityArchive(DArc.com_pop(PO),Popsize,maxnum);
                Fit=Dominated(DArc);
                Fit = (Fit - min(Fit)) / (max(Fit) - min(Fit));
                D2 = -Crowding(DArc.decs);
            end
            FEx
            %求评价指标的值
            ps=CArc.decs;
            pf=CArc.objs;
            if(i>16 && i<49)
                PS=PSS;
            end
            S_CR=CR_calculation(ps,PS);
            S_IGDx=IGD_calculation(ps,PS);
            S_IGDf=IGD_calculation(pf,PF);

            save(['PS and PF/',fname ,'_',num2str(run),'.mat'],'ps','pf');

            %pictures(ps,pf,PS,PF,n_var,n_obj);
            S_PSP=S_CR/S_IGDx;
            IGDx=[IGDx;S_IGDx];
            IGDf=[IGDf;S_IGDf];
            CR=[CR;S_CR];
            PSP=[PSP;S_PSP];
            run=run+1;
        end
        time = [time;datestr(now)];%当前时间
        mean_IGDx=mean(IGDx)
        std_IGDx=std(IGDx);
        M_S_IGDx=[mean_IGDx;std_IGDx];
        mean_IGDf=mean(IGDf)
        std_IGDf=std(IGDf);
        M_S_IGDf=[mean_IGDf;std_IGDf];
        mean_CR=mean(CR);
        std_CR=std(CR);
        M_S_CR=[mean_CR;std_CR];
        mean_PSP=mean(PSP)
        std_PSP=std(PSP);M_S_PSP=[mean_PSP;std_PSP];
        save([fname,'.mat'],'IGDx','IGDf','CR','PSP','M_S_IGDx','M_S_IGDf','M_S_CR','M_S_PSP','time','ps','pf');
    end
end

