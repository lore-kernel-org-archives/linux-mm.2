Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD93E606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 13:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNWsIkOh
Received: by kanga.kvack.org (Postfix)
	id AFEAB6B05B4; Tue, 29 Dec 2026 08:16:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A88896B05B5; Tue, 29 Dec 2026 08:16:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 957006B05B6; Tue, 29 Dec 2026 08:16:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 19D5D6B05B4
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 08:16:25 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 897DCA0924
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:16:24 +0000 (UTC)
X-FDA: 85597069488.04.11DAFD6
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	by imf02.hostedemail.com (Postfix) with ESMTP id 8C6D080003
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 13:16:22 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rNWsIkOh;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.210.182 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798550182;
	b=f0+TFrmuXEZqXSQCIv+bO2czwMpo2SXdqqCsyl3mWWSfgqc8XGQlZ2vHqCeP58deKDo/+H
	LVjhknXqtrEZ6EhxyzKaaBTA3T7gHEhQ8D9r6CxBL5gGdCnaSVPZywgL9qYpeqN19g03mS
	cdatMi8uqQCmL/+bq4Y6VKpl6Ekq6eo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798550182;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yaYoXj881DpmBqLIGLLIMqA0uluU/A6+2nkgNnyZjSc=;
	b=OcZJmpAeS4c7ORVll0P2l8sps6BTzYHXxXmQF7t+N6ApLlBK04IJwntAjIa+eWszZMZ09A
	NA1dQDrHmFxOZmSJcUonXJOFIjFeN0LN4xvyvMWcozDxLF3VCQbZ545+UrMku9musGXgIT
	8Rvbt3c6QXbYwWUit7/7rvgi3lq0GPA=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rNWsIkOh;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of matthias.goergens@gmail.com designates 209.85.210.182 as permitted sender) smtp.mailfrom=matthias.goergens@gmail.com
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f2384e6587so2378076b3a.1
        for <linux-mm@kvack.org>; Tue, 29 Dec 2026 05:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798550181; x=1799154981; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yaYoXj881DpmBqLIGLLIMqA0uluU/A6+2nkgNnyZjSc=;
        b=rNWsIkOhQ9Ek0l9euM+AUBDJGRnizEibTN7dBEO5Jwt2mdnJouQOdS3rP2uT7VczD8
         oT3l3jJIgAusIW1uCwLfs5bAmfk4y0KFfQOY+XVnlBGB77owJ3rpmfTxU0g5xPh2Vy7N
         a63UbXpki2kTMk+7sHU26SL5macDiHYyYhrd0GoTjMXxbDtMADIDwsWIy9TwjR3CxokP
         WTrDZXPyRMGCH2FgJtzfOafwzca855Y3nIYo6PpYlmQLQjhgpkalV5T26Q6ZoIm7Xov5
         oaeVgggmMw+7i/hbQlnjtFYOmur4SxAf4IFKuNKJ9Dq8YZPSdzhXxIbeoDxzIANnd1Cf
         zTWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550181; x=1799154981;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yaYoXj881DpmBqLIGLLIMqA0uluU/A6+2nkgNnyZjSc=;
        b=nEREGJ9LN2Nqx1kiGY4SrsBgyZK7kqPyL3WW2L5IFN1CSg52z58FSA98B78z+orpe/
         dUl4W1mAb87tuTK1adKPPYNjM3rBXxTmS8BIJB+b2JalzOgcjZxSCT2uLEA8Mf76rUT1
         QZuTY10X3YBv3YT9gV1eT0YFjMEO73f3JYcxQzoI5yD+oiZFZ4FwF7DCsTD6/qel8IcS
         0lJi64JL4+7VGDEoQ5LxHTrLS9g5cd1azIg7vg/Kgc5jkf+gxVMn3IIh8ofwZX/8IkL5
         /UPntonuOJaAYnIHsd4O62FjxJHWdCLt6QwdZ+FCKS3Wu3LhP5rw/wOuXUbC4G5xcONj
         ofDA==
X-Forwarded-Encrypted: i=1; AL+hErGG6kbHl4/5KTJwzpZV9K4Oupyp8wlPJlvN4fTW5ZPhA/C46dDhcG/AhDsrcBToJE8bemzrZw0z5A==@kvack.org
X-Gm-Message-State: AB4q+uGBAUzN+YSkPRTL2n0JuCVCwRRROvfiePhv21bkkrHwyKuQ0e2Q
	yXPTSvCf6yAuovcF2aTgZAuYP/CzGlrkC/0qxLKovN4fovROZPLBgaBl
X-Gm-Gg: AZFdTZcPzQ2fWwcmqJPUoq/ql3ZLQ6/10pvIAKFJyV3kx+AvJLEulWek9tFEPQlWd5R
	03l2PO6OlUH37xipF7pZ6fBDUtBS2Fs35w9efTHzJbmW42r1DUonH6J2j65D6lOPSsdh7gex3Mu
	rt72rodmDiPRhPz93UvbAyIMgXYdqIXz/sF62+iKu91+IdCczxeKfhGaRX8u0ngljmyqi7LhC2Y
	aQ21kLB4UHOXP/yzOPcchCVeHSr6QBbsTdHJBI5s2Tw47nWHx5VecGP4maAVwcZKl2SakbohxOX
	oJfbOPlFwWVmh2q3Pwp81x3lT4wpDXilSEQkaJ9Ls/dQbZLUk2OaDxN86kCBMDzZpWX8Bx0ToLz
	HVyrq4LkECExIlSk0yazvJfEdcJMkh+tiIdW5RavYOcYTfA81slZLM9iQ+WV3zNwgayPX1tIroU
	+Qm5KLTZKAjOm7yTCwbvfUsOIldW6YgpwmETeTuFB0+IHYlo1goVnZWs4udBxpZo3SdOHApLJM+
	zeA7mmrK67l9JzTba4RDMDAP7XCZYwPkZY2TI+OigsWI+sBZSiAHMP+eQYkK7GOLWx/g6dwDrD+
	B+PS08rVfp5YsG1feMH7DV4T6qd0yTk0q9vf1DuJvd11C3nSB9d0zSk5hI3vH7fNFJZuM0PZI+M
	nAF3DdN1QZgzpuHEc3vz4HYzDpzV2M+RVpv01jtcsdmaxtVGaeP1TF3Njl7874l/WzVqIRFxcwP
	WLfl0udmZHKqXpc42YjTG7pQo4bPElClqfkG0=
X-Received: by 2002:a05:6a00:4219:b0:8e2:1c28:59b4 with SMTP id d2e1a72fcca58-8f274de9b80mr18307743b3a.28.1798550181234;
        Tue, 29 Dec 2026 05:16:21 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264330sm22469388b3a.32.2026.12.29.05.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:16:20 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: liuxiang.277@bytedance.com,
	akpm@linux-foundation.org
Cc: ridong.chen@linux.dev,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	baohua@kernel.org,
	baolin.wang@linux.alibaba.com,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	david@kernel.org,
	ljs@kernel.org,
	kasong@tencent.com,
	axelrasmussen@google.com,
	yuanchu@google.com,
	weixugc@google.com,
	baoquan.he@linux.dev,
	lianux.mm@gmail.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
Date: Tue, 29 Dec 2026 21:16:15 +0800
Message-ID: <20261229131615.559130-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229070153.2580621-1-liuxiang.277@bytedance.com>
References: <20261227101357.990838-1-liuxiang.277@bytedance.com> <20261227192558.949354bdecb16afe88423eed@linux-foundation.org> <20261229070153.2580621-1-liuxiang.277@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 8C6D080003
X-Stat-Signature: bkfe7a1s1nhwn55kjwtmygp6mkumcwdz
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798550182-793037
X-HE-Meta: U2FsdGVkX1+tfYexkHxU9jsOmfWF1qs3KvsVYxq0+6+2DlysszAY5CqCM4cD5Jk3YiyuJOME52/9jqrFZM2/W+YCKvEO6nx5d+ix2gbv4lNYLlxPGtAakQMZ2BTy/Qas7/uu8bE7E/IimbKxsgrZ1RM166oP0rM/5fxTkOOHO2Yn8wWavJOSUnBkn6oBcXjafnEyaXBFgJpuLQ7ySVZjpcCVvroSCBpcDC58lE1zCUGb9EbzqHiu3cLoHHJxkCMXAOfwgO851p2L9L1P7ORMuUS1PVZqo9fPK0Efk5GNhdqtjhJLgpRA884DZFQwevvS+WoQP+jWBfyKJ/inlXHtIIENnqYfhvqyaynDe3s0m74/GD3j6//+qlHSKopT/LVU7sO7sHvzsR0SaR09Y3hviAl67abGZmTOFFMQ6CttbYMKOTSGmtLEpPiXghEs95+stEf1C0nQaqdUr2C0g3vR7d/j+9AdYSBVo4lEJsYKHGmAzsEae1AGVTa9C/8KIVH4s4lycMA5OJlPvGU2mod30qNE31DLVyzBRg9IvZo1DEKR4a1mDE9BmhSOhdC3ImJZfylaqlbuv5N8MXKjnGUYth+RxuYbeQb0fiW6iblk3RPcX9lImiqId8qxCALZNo2JS+IwANBnovCfXeBBIgKFV1doZhytTJo455wJ132QsPs0qPlTPU6cWcQEuYZetReqacSohAtR5tjnwm4BxcEEYEB34MLRmlhN4Dn/X5vD3MMe4ANoBUtp5llBjNzPuyenacul98K7p+xbC/CGVaXWowYLU2wVvestgHLR0AotWcC/pN0djxNZX4oh/LC1tJ/MblpcqblMqaTCo7V8HAn45AeiVSi0ggZIZ1hoO/MhistBNocDpsRZrDxKnDr5mk1HOgJuPa6JbyI/o/Wi9OmZi35tY5G8kQrjHjkTbI7bIWQMpZu4xBWN4XG6+A+PRnypkAVIsTnkE4vrrcFUcNZ
 r8f0kIXi
 O16ZUZlhOK/MRPe4Hg+YHWq6Cfuj4AAcX4GkZ2JEyHh84vje9swyWhDmIp9SN8aBgL6BNbTHtw4JFL3BT5oTDrjRlptbQfdOAejmEF3opakGFpnaQc0yFPiTaGLrXK9Q/CKTRhcRHFIfQJjtZ4oz77pLuCg9YU+RGySO0RWKrK6MZ/Nv546oQmAoAFOnn4zolwWn6+MdcEojkGK5rZxJcVyyqS7+7I9tfnQfeY7WHVi+owCbKTUcXK/WdtNYUvhg5tnb+5igyd23DcUODjAqHx9YNlwVCyMddq9B77pdEzUn9GAwRnPcyuDMHALCP9urqWR775t4okHcDnhO+KC3KBubSTNGH12/UTSndcf6l1g8l8YKFcOe/kSxUlMjYpOTlbbPgMz9x9UlRxI/wzG+YwvNDRkCR74wK1ef5Ghsj6pgz2OQ6ZiqGlLljHPdm8NIAOm3v34hIGXPxuyXiKfDG9zbK3UUqkpaJPwdUQbINKUPVqhhGWQy9v2pFNI9/yl5RJVV5OTVCSV45/lz5KEgAarEtGVwczGSKKciclBIVIC0sjmFkO6VF+1osKIWYOr8lb0u4nt8T12V/WY77ORxRGvl7E56KAL/+t4XVTi76xBY/iNR+ExEL2PicELA1hb2TfXK26zQr8B0cALchniSCZOuIeviTyix2tibpn4P2zDaCWf2ROVnePdr/xpfk48ZWlYUmc9BC47ofIT1zWHK1OfKKEJS32hqDkyNi47Dr8eMuG/c=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Xiang, hi Andrew,

On Tue, 29 Dec 2026, Xiang Liu wrote:
> So I still lean toward restoring the pre-664208a30604
> invariant here, and treating any special handling for readahead folios
> as a separate topic as Barry suggested.

I agree, your patch is the right fix. There's one more reason for it that
nobody has mentioned yet: with locked folios at the tail, the kernel can run
out of memory while plenty of clean page cache is left.

Andrew, readahead that never gets used costs some performance when it goes
through the list again. But leaving locked folios at the tail can get
processes killed.

If the locked folios at the tail add up to 32 pages or more, every scan of the
inactive list isolates the same ones and puts them back. Direct reclaim makes
no progress, and after 16 rounds the kernel declares OOM. One 2 MB folio is
enough if nobody else isolates it in the meantime.

The script below shows it on an unmodified kernel with the classic LRU. It
starts eight reads of 2 MB from a slow disk (dm-delay), and then dd reads a file
larger than RAM. With "vm" the whole VM runs out of memory. With "cgroup" it all
happens in a cgroup with memory.max=64M.

Runs that ended in an OOM kill, in emulated guests (QEMU without KVM), in
shuffled order:

                               unpatched   your patch
  v7.4, whole VM                12 of 12      0 of 12
  v7.4, cgroup                  12 of 12      0 of 12
  mainline, whole VM            12 of 12      0 of 12
  mainline, cgroup              12 of 12      0 of 12

Mainline is ec4bfec84a86 from 28 December.

I first saw it without a slow disk, with four threads reading a mapped file
larger than RAM. With 4 vCPUs on one host CPU and 100 ms time slices, 26 of 400
KVM guests panicked, and 0 of 400 with the same check as in your patch. Half of
both had other patches of mine applied, which made no visible difference: 12 of
200 panicked with them, 14 of 200 without.

In all 26 panics the last folio on the list was a locked, unmapped 2 MB folio.
In 4 of them it was still being read in. In the other 22 it was already
uptodate, which fits khugepaged: it adds the new huge folio to the LRU list
before it unlocks it, without an extra reference, and if it gets preempted
there, reclaim is stuck behind that folio.

664208a30604 is in v7.4, so I think the fix should go to stable, too. Could you
add this to your v2? Please use any of the results above for the changelog.

Cc: stable@vger.kernel.org # 7.4

Tested-by: Matthias Goergens <matthias.goergens@gmail.com>
Reviewed-by: Matthias Goergens <matthias.goergens@gmail.com>

Matthias

repro.sh:

#!/bin/sh
# Run as root in a throwaway VM with 768 MB of RAM: sh repro.sh vm|cgroup
# Needs CONFIG_DM_DELAY. The files are sparse and take no space.
echo 0 > /sys/kernel/mm/lru_gen/enabled
truncate -s 16M slow.img
truncate -s 1500M big
loop=$(losetup -f --show slow.img)
# Reads from this disk take 5 minutes, and their folios stay locked until then.
dmsetup create slow --noudevsync --table "0 32768 delay $loop 0 300000"
slow=/dev/$(dmsetup info -c --noheadings -o blkdevname slow)
gcc -o hugeread hugeread.c
if [ "$1" = cgroup ]; then
	mkdir /sys/fs/cgroup/t
	echo 64M > /sys/fs/cgroup/t/memory.max
	echo $$ > /sys/fs/cgroup/t/cgroup.procs
fi
./hugeread $slow &
sleep 3
dd if=big of=/dev/null bs=1M && echo "no OOM"

hugeread.c:

/* Start eight reads of 2 MB, each into one huge page of the page cache. */
#include <fcntl.h>
#include <signal.h>
#include <sys/mman.h>
#include <unistd.h>

int main(int argc, char **argv)
{
	int i, pid[8], fd = open(argv[1], O_RDONLY);
	volatile char *p = mmap(0, 16 << 20, PROT_READ, MAP_SHARED, fd, 0);

	madvise((void *)p, 16 << 20, MADV_HUGEPAGE);
	for (i = 0; i < 8; i++)
		if ((pid[i] = fork()) == 0)
			_exit(p[i << 21]);
	sleep(1);
	/*
	 * A page fault holds a reference to the folio it waits for, and that
	 * keeps the folio away from the tail. The reads go on without it.
	 */
	for (i = 0; i < 8; i++)
		kill(pid[i], SIGKILL);
	pause();
}

