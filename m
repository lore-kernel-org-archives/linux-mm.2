Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3ACE1606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 12:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGHw6PpQ
Received: by kanga.kvack.org (Postfix)
	id 5A5CE6B06EA; Fri, 11 Dec 2026 07:05:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 57D576B06EB; Fri, 11 Dec 2026 07:05:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4929F6B06EC; Fri, 11 Dec 2026 07:05:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2431C6B06EA
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 07:05:58 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B9A4AA0A9F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:05:57 +0000 (UTC)
X-FDA: 85531573554.11.5B1E7E9
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	by imf25.hostedemail.com (Postfix) with ESMTP id 83700A0011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 12:05:55 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qGHw6PpQ;
	spf=pass (imf25.hostedemail.com: domain of krystianmkaniewski@gmail.com designates 209.85.208.43 as permitted sender) smtp.mailfrom=krystianmkaniewski@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796990755;
	b=CM+IGwlOACrsb+i+6x8C2e/k67BvXU2l1WO5mQHIP41tZPtrJSp2gMkhvXdydQb5skIN2v
	TsVBnuB1P/15OdiL7d4ZVC9apOLYHZKjrAJiQqACupzC9ObjaOjhW7eE0QAdmI9hi7z0eX
	KjlxY+w57UCekBuPmxj5tQPc5UDtvWg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796990755;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=NfhfkZXq9M7EImqOXn4kT15V1h2wvTGlZpRiTmjU6qo=;
	b=e08YUHX9AEm3JQhpCezM3uVdLRox9UqgvynQLucarCna8/izkED62TxxWLoGV6SdkglEKG
	u4G/wuayaZybIBvi3n0baTe4MGOYGtGO24b99lvUXF5REhWZ0rdm9nXu4o4t9GNo0HLYQN
	fVH9Y2VmIG1FYDhh5suwjdCM+SOMAvY=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=qGHw6PpQ;
	spf=pass (imf25.hostedemail.com: domain of krystianmkaniewski@gmail.com designates 209.85.208.43 as permitted sender) smtp.mailfrom=krystianmkaniewski@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so839611a12.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990754; x=1797595554; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NfhfkZXq9M7EImqOXn4kT15V1h2wvTGlZpRiTmjU6qo=;
        b=qGHw6PpQlvg2V5/UwWEUlmv8M/bhLBnNlk4EyOZcygoqy1ztpNWi/YJJZZ2JMP2P4/
         ML5NrCwyjGmG95M4xWafyYNYwFIBEqI0kvqe2CSf3qQOs3PfYXspXWSyEs2aFQeOa89H
         OOKCScnDg61wVFaIJM82yCdIER1UkL7LY5cLLlXmx6evax4v51JrpADMKuQ8HHYEaLkU
         PMDqaNU+sf49qWtDm/dVdhLvKFq9dOmlkPcsugaE26Sg+i2lLah5goNPVOCia7GEmAzT
         uWZY6g7D8Bm5LwQM/dtz5Uj/EbooUBCTvN1Ze8Pxk1QkIsgIZInxI5CDsgwxrLcf2Gm/
         zAbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990754; x=1797595554;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NfhfkZXq9M7EImqOXn4kT15V1h2wvTGlZpRiTmjU6qo=;
        b=rBgGa2E+zwRVGM0sTJFldhj7NoUZptJZFWZTozLV8uwNKcZaGfeHuqsa0zlyirOo5w
         uVRgkbGpIN+/3PjiHTmVABJCCQflGNykYSVIuHGf7W3HXZd4PXA1D9SU97Y9sDpfX3aM
         t3d7liNIftpWmx0RKyrmsBsMr4hl2yRi430LZB3CK8W5KvUX6FH+Nr9z4szY2Hhqevec
         7+a8M9KXKWfL7s6+O3SWMQN3SqS+btjMDpk1r3+qtduW85/1oR19jqQ4i21OSIS/FbvD
         fQuqMrdmt9TsCecOjIek/cDuxSpLdkt0h6sQUCIX+jYpgM0TLiVMnf3bV1YRBJS27GzJ
         Ep5w==
X-Forwarded-Encrypted: i=1; AL+hErFY+j8jVb4ZBvng5EbtFo/N32H4XqPjizyMYBG65Iouvfpl/JVgDCwkaVvpKPEcroVSBsmLVzkcJg==@kvack.org
X-Gm-Message-State: AB4q+uF4y6mo5zLV6zJ/r2q7rgMWKAmhcrZJPhWFIIKEhhUxtTDbPtqk
	e3neav/sP6BYt6XENiz8Vmmie8il81YOL2gUhAKGPUtNFjiHdU7RW0HG
X-Gm-Gg: AZFdTZdYuTuhv2jxuKA480d1RYUm+pCKdXxZAjUZMJZcqUa53h23DIVMecjE8GAtTma
	2wtqAh7AnWPd3PhCk4cnyUov4M2ZMH+0flNbXyhYfbZSpDB92ecoc5QZeLqu8xEpWuUB0N/4r6x
	ptACNVE/NhpZWppZkwgGpjOLZI0UQiRS0j4NpSoZPd6QW/2QcldalbyRuOJfXd9p9ZqIiBpSsKB
	UaMc9K5zisvp3LNUEWNCwW9pFPV7Bs5Lcvpu2CxbkBsb6OLHU3Wp1pFZaJrrIzhbtq6HzSSlTO2
	rjNJzhGX0ZnsSYKvVXDCvKOApZ7khYhgHJGcFXKgvA5e8Rash1LQgIwRc3i4mf6V3Gj9pcVUWjK
	UXHiJU2XZEwWPHowfnyIwVoSflVy72lJiPRenHJ2WHjQEYGzzhxvGcXgKdiafVFyFenp2+uTgQG
	wEdlwtrdIleq4kjcJYPL6B2N7Y26Z1fb69i72TMS5rFu3aJuGo3YQLh8qvLcNuy0do3uZubfi0D
	SbaP8cCSmbNeG1hFRx6zH5VQKDMwgla09+vWNUC+wx1QsbQZpzPskCK/71jIn0fE5VgRgcH4QbB
	leIuuRjEc1/Mr3xOhuuNeTjsQDQZsSrBTo5sdjncsgvd5Q2HC1UleOcyxdU40udgZearNlhvlsq
	Z4paVnqQtwblTE3BrhuKE5XWKjiKDLTVeCI906BRqggA4au4w6bgcdJ5UUQg+2mHLk8UZgJ9Je2
	oMasLkQeb84KDTdvdUTqyzr1evCasSHH8oUy5EyBX6jojSg5eIrwdttjnO2nQaQzk=
X-Received: by 2002:a05:6402:c6c3:20b0:6bc:6c5c:c785 with SMTP id 4fb4d7f45d1cf-6c16c6c69f1mr1006613a12.7.1796990753778;
        Fri, 11 Dec 2026 04:05:53 -0800 (PST)
Received: from [192.168.100.100] (87-205-15-91.static.ip.netia.com.pl. [87.205.15.91])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15fda206csm661268a12.8.2026.12.11.04.05.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:05:53 -0800 (PST)
Message-ID: <18525572-c2ae-4464-a193-8c5f6050d566@gmail.com>
Date: Fri, 11 Dec 2026 13:05:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [syzbot] [mm?] INFO: rcu detected stall in __dentry_kill
To: syzbot <syzbot+f8ccdac0a7eede0e1ae5@syzkaller.appspotmail.com>,
 akpm@linux-foundation.org, hannes@cmpxchg.org, jackmanb@google.com,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, mhocko@suse.com,
 surenb@google.com, syzkaller-bugs@googlegroups.com, vbabka@kernel.org,
 ziy@nvidia.com
References: <69a69eb7.a70a0220.135158.0008.GAE@google.com>
Content-Language: en-US
From: Krystian Kaniewski <krystianmkaniewski@gmail.com>
In-Reply-To: <69a69eb7.a70a0220.135158.0008.GAE@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 83700A0011
X-Stat-Signature: abgtsiasuh1qkeyhsqg8etcpyud8g5hf
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796990755-755879
X-HE-Meta: U2FsdGVkX1//FxPAeeNdN6l+G6L/RDke6fwnXg42O/lM7wSj9UEyeT8LmV9KHRgcEuM3oXejb+gFySNHsl+TGtX+XfxSTakQggzrcjyeExiYJg9sKt252xH9PLp7Mp3q/t9KIwZJLBh2Kr0LVQi+W6Ms+fSnImChyQj50C9DJNI7vK3A6Ns5w3vk+SmTrNrYwDgl03dByoXc+vATBDKw21hCFpA88VfMRf/xZcAhmHOcfpqt1BphfQtv1NdH1iUPCTWt5urox6heLxQnzAmQOK58wTqt1lmAvY81uF9+U/Bc9TlmSmtedJwBFRZamWDWkdXEBvHtZOrwRw6HT4rzQJRjhivwBQ6o6NFhzzZZJeuDUUlmRnKp+5TSzg92jQ5yWICr8G7jno/Tf8ISUWlY0idWGOEuTouJ74u6QNDAHUPqOdLulHofTbTvacIw4TFVaMqTU/Q939MlJaX58BUlJ0WON2kVjYe6rDg24Z41YtGYq/brLOqNlMfFz5VGGTwRbwTm7FllwDU+08oyGJaQfx78F0Xd8djelMoR4NfgT/54RCKYUZs6W1aSxWd4nobpcft0ECrisgcXsbhQAXxPxc+rYuyB9WhSuPt8n+LDFt7v7VDa3rApgxZAHt/Baj0DU1az2AxVU+Om2+s3JlSkZ098GZ7TOr0BHNMEJLex2orcqaiZNN+7clM/ExL37jS5A06eYNcoLP8/vGgP4koVVfwn1/n9qdbRCbo+kHZ2h9pytTmVYgyPrIWrBqobZj06Bzut9l7Ar6A781y3mi4S40CidKK9sAtOKcMeFlJ68k3DTcR0c8d+bOHOQxGXSQgrzLboNKK/9BWHQE6IgpM6EkX4OARI4BjjIJrBxG3OVw3BTPZLfpf9OQIBlNU43MGQmT1IZrVf3d0EW7yQbI07lIzUt33Wfd6b+45aTff3kSg8vhnWzJ4jKZeIsCxF+c42WXjMUFLPz06UZD2pHzB
 rk6pgedZ
 El09hf36+6QeRyjaaoFYwPvPtCNUjEeWTBSl94WUlIUPNTQ6YkaY0RopqTaIdAjqJYn/C+pAzt6QimXjm0hlpZsD0EUeQaezsWyCmvOiLD5X6ujgo6qQPC65lg06tRMOkQXp0NJeEDDYTfEhmMJ69B6cF8KmO4FksfI/H3/z/DbALEwKSVnQQNqb3B94aslz90g8UnT5T+VbZplPi1FM4kcFRSn5vJmihA0WlrGK18SHNRgwhQMsP5ulgwhwAAfX0gWqvzTlQKYVUgdRSdMulg44QAhH9hrDZ6Pbnk7VRlbx/j4JueQhmofe/C0GJaDL01GhSd+Hp4VoITB6Q/rSrTcRAGz5ENG/Y5QtPE4LAkVWcnE+SmdvwiV0Pe/D0k6W/j0LOMtw2eQdoBMXPDNPbf+GGsdr3FvoebuaGLqYk/Vf709UwP6vMBZQKeEwEpoJj8jZZ6gMLjY1YSmqqrthrc9uykTHvhfWST6I0nWw4lNOm88JT32vFKNA32wlyKeoh6FBrJMwZWINwd6ZIy9hSQu/ERcXcWtzgKySGIVMHyN8Kjie1SoJ6nTTKWF752hblmkLtSZgg+9aYirnP3ygJYZ0+j/Romfv8632R+EDsEg2UBQHmVcinNXJPT0viwoTAWRG7VhldGFuuQcBgiZELxTNDxKsEycKtBMY+/gYL4nfT6i8e+qKQfUsUBIxOTfJ/rxeLHvBH7hkWLX3QsoJ3RhCDlXcFEeO5ZXXAHPTEPl5ENI+p84RDXu2Bhi8bTsVjlH9QrMjzwMcnzJwgfs/hbAzt3kGghSNGLv3sNzDxzUhmGSUN4wmCV7NNYia6+tEtUl+ksVlFJBgLfDGyHGl0HZwKzvAlG37QWN5dkE7tTVOMxBnmapYICxtKya91VGBfE2b9jv1QsqtRUyrSQvWFDQqtxhxFAPfJV4ll9PXQaT/Dau0EcaMnAAoEtnmztuk2+n6KGhLoPHugv4ma6CQYIiInqfsl
 KrHCgMYl
 Q6kl1W9XtrmU886LKtMhSdlMHC1+tzgX6G8mvXEkz2YihLRe5hd/a+bbnfFXYlsbDga/E+/GhkXGa8QsrOnCdYNLxrI8Ct5VAHgkQW/s0xb/sZsduOfBKXYKyJEtPkAjSy8noImm05i3oBc1yCGk4xGITKv7SN9VpyCGcee02e7rqfksv1AOpoyv2b0GOZ4weg2ZKSkPRpgW0uaPRuvaRaZ5Npoo992QBUuZaVmg6HlW70tyYae8BHZLB59WEU0XJLFI1bTpT4xhhHpZnwGo8JN0dKw3c8Xi8WX+PP4JI7Tn39frSk61kGndXOUjtMRJQeWkpOAqPUex2npPPe1hdatPQWvMyuFyOCAAhS19MahHvfPXqxQ2lq/+jEzRQw9Z9A3n0dUSvd/2WVu0bMfAMdNLXP4h+K4lKZDS40qib9XdpJ9o252WSBEoEKSRVDsCXR7tO9lf5YbAcEDC2Gbmd7gYztcA8yz8rrwMkVvhYA7wWrXzDuqNjtYtBijZjO/nSfb16Uolj6oApLtoHpeiSQuChWYeIEnzPGKff232U6RvcrnXpPiVwE4sR+TSoziPnm9XxOy2icNHmPPl+43MMuQ6LmvmY8v5E7InI+fPbqBwD/KVm2SYng==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 3/3/26 09:41, syzbot wrote:
> Hello,
> 
> syzbot found the following issue on:
> 
> HEAD commit:    2f9339c052bd Merge tag 'spi-fix-v7.0-rc1' of git://git.ker..
> git tree:       upstream
> console output: https://syzkaller.appspot.com/x/log.txt?x=17ee2d5a580000
> kernel config:  https://syzkaller.appspot.com/x/.config?x=af6ed0125ed44356
> dashboard link: https://syzkaller.appspot.com/bug?extid=f8ccdac0a7eede0e1ae5
> compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
> 
> Unfortunately, I don't have any reproducer for this issue yet.
> 
> Downloadable assets:
> disk image: https://storage.googleapis.com/syzbot-assets/80058c3aa6af/disk-2f9339c0.raw.xz
> vmlinux: https://storage.googleapis.com/syzbot-assets/b80f7bb94c82/vmlinux-2f9339c0.xz
> kernel image: https://storage.googleapis.com/syzbot-assets/2aca3560fd76/bzImage-2f9339c0.xz
> 
> IMPORTANT: if you fix the issue, please add the following tag to the commit:
> Reported-by: syzbot+f8ccdac0a7eede0e1ae5@syzkaller.appspotmail.com
> 
> bridge0: received packet on veth0_to_bridge with own address as source address (addr:8a:88:71:a0:4a:94, vlan:0)
> rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
> rcu: 	Tasks blocked on level-0 rcu_node (CPUs 0-1): P10337/1:b..l P10386/1:b..l
> rcu: 	(detected by 1, t=10503 jiffies, g=42749, q=1178 ncpus=2)
> task:syz.1.1104      state:R  running task     stack:26792 pid:10386 tgid:10385 ppid:5832   task_flags:0x40054c flags:0x00080002
> Call Trace:
>  <TASK>
>  context_switch kernel/sched/core.c:5295 [inline]
>  __schedule+0xfee/0x60e0 kernel/sched/core.c:6907
>  preempt_schedule_common+0x42/0xc0 kernel/sched/core.c:7091
>  preempt_schedule_thunk+0x16/0x30 arch/x86/entry/thunk.S:12
>  __raw_spin_unlock include/linux/spinlock_api_smp.h:169 [inline]
>  _raw_spin_unlock+0x3e/0x50 kernel/locking/spinlock.c:186
>  spin_unlock include/linux/spinlock.h:389 [inline]
>  zap_pte_range mm/memory.c:1959 [inline]
>  zap_pmd_range mm/memory.c:2021 [inline]
>  zap_pud_range mm/memory.c:2049 [inline]
>  zap_p4d_range mm/memory.c:2070 [inline]
>  unmap_page_range+0x152f/0x4840 mm/memory.c:2091
>  unmap_single_vma+0x153/0x240 mm/memory.c:2133
>  unmap_vmas+0x295/0x590 mm/memory.c:2171
>  exit_mmap+0x1ef/0xa30 mm/mmap.c:1302
>  __mmput+0x12a/0x410 kernel/fork.c:1174
>  mmput+0x67/0x80 kernel/fork.c:1197
>  exit_mm kernel/exit.c:581 [inline]
>  do_exit+0x78a/0x2aa0 kernel/exit.c:959
>  do_group_exit+0xd5/0x2a0 kernel/exit.c:1112
>  get_signal+0x1ec7/0x21e0 kernel/signal.c:3034
>  arch_do_signal_or_restart+0x91/0x770 arch/x86/kernel/signal.c:337
>  __exit_to_user_mode_loop kernel/entry/common.c:64 [inline]
>  exit_to_user_mode_loop+0x86/0x4a0 kernel/entry/common.c:98
>  __exit_to_user_mode_prepare include/linux/irq-entry-common.h:226 [inline]
>  syscall_exit_to_user_mode_prepare include/linux/irq-entry-common.h:256 [inline]
>  syscall_exit_to_user_mode include/linux/entry-common.h:325 [inline]
>  do_syscall_64+0x668/0xf80 arch/x86/entry/syscall_64.c:100
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> RIP: 0033:0x7f663f59c799
> RSP: 002b:00007f6640521028 EFLAGS: 00000246 ORIG_RAX: 000000000000001c
> RAX: fffffffffffffffc RBX: 00007f663f815fa0 RCX: 00007f663f59c799
> RDX: 0000000000000017 RSI: ffffffffffff0005 RDI: 0000000000000000
> RBP: 00007f663f632bd9 R08: 0000000000000000 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007f663f816038 R14: 00007f663f815fa0 R15: 00007ffe16d21cd8
>  </TASK>
> task:syz.3.1088      state:R  running task     stack:26216 pid:10337 tgid:10337 ppid:5827   task_flags:0x40064c flags:0x00080001
> Call Trace:
>  <TASK>
>  context_switch kernel/sched/core.c:5295 [inline]
>  __schedule+0xfee/0x60e0 kernel/sched/core.c:6907
>  preempt_schedule_irq+0x50/0x90 kernel/sched/core.c:7234
>  irqentry_exit+0x17b/0x670 kernel/entry/common.c:239
>  asm_sysvec_apic_timer_interrupt+0x1a/0x20 arch/x86/include/asm/idtentry.h:697
> RIP: 0010:__sanitizer_cov_trace_pc+0x3f/0x70 kernel/kcov.c:217
> Code: 05 12 a9 00 01 ff 00 74 1b f6 c4 01 74 07 a9 00 00 ff 00 74 05 e9 d1 30 88 09 8b 82 54 16 00 00 85 c0 74 f1 8b 82 30 16 00 00 <83> f8 02 75 e6 48 8b 8a 38 16 00 00 8b 92 34 16 00 00 48 8b 01 48
> RSP: 0000:ffffc90004ba7188 EFLAGS: 00000246
> RAX: 0000000000000000 RBX: ffffea0001354c80 RCX: ffffffff827e8e11
> RDX: ffff888020f90000 RSI: ffffffff827e8b0d RDI: ffff888020f90000
> RBP: 0000000000000000 R08: 0000000000000001 R09: 0000000000000000
> R10: 0000000000000001 R11: 0000000000000000 R12: 0000000000000001
> R13: 0000000001640274 R14: 0000000000000000 R15: 0000000002b60289
>  __update_page_owner_free_handle.isra.0+0x6d/0x4d0 mm/page_owner.c:284
>  __reset_page_owner+0x93/0x190 mm/page_owner.c:321
>  reset_page_owner include/linux/page_owner.h:25 [inline]
>  __free_pages_prepare mm/page_alloc.c:1433 [inline]
>  free_unref_folios+0xaea/0x1790 mm/page_alloc.c:3040
>  folios_put_refs+0x53c/0x840 mm/swap.c:1002
>  folio_batch_release include/linux/pagevec.h:101 [inline]
>  shmem_undo_range+0x5e5/0x1570 mm/shmem.c:1149
>  shmem_truncate_range mm/shmem.c:1277 [inline]
>  shmem_evict_inode+0x39e/0xbd0 mm/shmem.c:1407
>  evict+0x3c2/0xad0 fs/inode.c:846
>  iput_final fs/inode.c:1966 [inline]
>  iput.part.0+0x605/0xf50 fs/inode.c:2015
>  iput+0x35/0x40 fs/inode.c:1981
>  dentry_unlink_inode+0x2a1/0x490 fs/dcache.c:467
>  __dentry_kill+0x1d0/0x600 fs/dcache.c:670
>  finish_dput+0x76/0x480 fs/dcache.c:879
>  dput.part.0+0x456/0x570 fs/dcache.c:928
>  dput+0x1f/0x30 fs/dcache.c:920
>  __fput+0x519/0xb40 fs/file_table.c:477
>  task_work_run+0x150/0x240 kernel/task_work.c:233
>  exit_task_work include/linux/task_work.h:40 [inline]
>  do_exit+0x829/0x2aa0 kernel/exit.c:971
>  do_group_exit+0xd5/0x2a0 kernel/exit.c:1112
>  get_signal+0x1ec7/0x21e0 kernel/signal.c:3034
>  arch_do_signal_or_restart+0x91/0x770 arch/x86/kernel/signal.c:337
>  __exit_to_user_mode_loop kernel/entry/common.c:64 [inline]
>  exit_to_user_mode_loop kernel/entry/common.c:98 [inline]
>  __exit_to_user_mode_prepare include/linux/irq-entry-common.h:226 [inline]
>  irqentry_exit_to_user_mode_prepare include/linux/irq-entry-common.h:270 [inline]
>  irqentry_exit_to_user_mode include/linux/irq-entry-common.h:339 [inline]
>  irqentry_exit+0x1f8/0x670 kernel/entry/common.c:219
>  asm_exc_page_fault+0x26/0x30 arch/x86/include/asm/idtentry.h:618
> RIP: 0033:0x4021000
> RSP: 002b:0000000000000009 EFLAGS: 00010246
> RAX: 0000000000000000 RBX: 00007f8bdda15fa0 RCX: 00007f8bdd79c799
> RDX: 0000000000000000 RSI: 0000000000000001 RDI: 0000000000000001
> RBP: 00007f8bdd832bd9 R08: 0000000000000002 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
> R13: 00007f8bdda16038 R14: 00007f8bdda15fa0 R15: 00007ffe5ae86398
>  </TASK>
> bridge0: received packet on bridge_slave_0 with own address as source address (addr:aa:aa:aa:aa:aa:1b, vlan:0)
> bridge0: received packet on veth0_to_bridge with own address as source address (addr:8a:88:71:a0:4a:94, vlan:0)
> bridge0: received packet on bridge_slave_0 with own address as source address (addr:aa:aa:aa:aa:aa:1b, vlan:0)
> bridge0: received packet on veth0_to_bridge with own address as source address (addr:8a:88:71:a0:4a:94, vlan:0)
> bridge0: received packet on bridge_slave_0 with own address as source address (addr:aa:aa:aa:aa:aa:1b, vlan:0)
> bridge0: received packet on bridge_slave_0 with own address as source address (addr:aa:aa:aa:aa:aa:1b, vlan:0)
> bridge0: received packet on veth0_to_bridge with own address as source address (addr:8a:88:71:a0:4a:94, vlan:0)
> bridge0: received packet on bridge_slave_0 with own address as source address (addr:aa:aa:aa:aa:aa:1b, vlan:0)
> bridge0: received packet on veth0_to_bridge with own address as source address (addr:8a:88:71:a0:4a:94, vlan:0)
> bridge0: received packet on bridge_slave_0 with own address as source address (addr:aa:aa:aa:aa:aa:1b, vlan:0)
> 
> 
> ---
> This report is generated by a bot. It may contain errors.
> See https://goo.gl/tpsmEJ for more information about syzbot.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
> 
> syzbot will keep track of this issue. See:
> https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
> 
> If the report is already addressed, let syzbot know by replying with:
> #syz fix: exact-commit-title
> 
> If you want to overwrite report's subsystems, reply with:
> #syz set subsystems: new-subsystem
> (See the list of subsystem names on the web dashboard)
> 
> If the report is a duplicate of another one, reply with:
> #syz dup: exact-subject-of-another-report
> 
> If you want to undo deduplication, reply with:
> #syz undup
#syz dup: INFO: rcu detected stall in handle_softirqs (3)

This report has the same root cause as the referenced bug. A delayed TAPRIO
hrtimer callback causes advance_sched() to replay every missed schedule
entry in a single interrupt. When processing one entry takes longer than
its interval, the callback cannot catch up and the CPU remains in the
hrtimer interrupt, starving RCU.

The different task and top-level function named in this report only show
where the RCU stall was observed. They do not indicate a separate root
cause.

The common fix is commit 7a48731e43e3 ("net/sched: taprio: do not replay
missed entries in advance_sched()"). The December retest used the net tree,
which did not contain this fix.

-- 
Krystian Kaniewski

