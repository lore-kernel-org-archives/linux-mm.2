Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9368D606A32F
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 13:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T24ly5Ql
Received: by kanga.kvack.org (Postfix)
	id 56F836B00EF; Tue,  8 Dec 2026 08:05:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 520976B05B0; Tue,  8 Dec 2026 08:05:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 40FC06B05B3; Tue,  8 Dec 2026 08:05:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B77956B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:05:50 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 45057A0B88
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:05:50 +0000 (UTC)
X-FDA: 85520838060.18.B9029A2
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	by imf11.hostedemail.com (Postfix) with ESMTP id 979B44000A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:05:48 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=T24ly5Ql;
	spf=pass (imf11.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796735148;
	b=uhzf/C+W9lAZXtBN0rA299ZNixvmxLzCeoA2bVkm5I4y1UayerrTXLXAkmSVw7jX/OU3F5
	CU89GfjmDT6ZJ+9QX6Mqp8oVYVGEaqmqtpGFOYrnrlfemhaI0AcJ2jupdnt3SdH4OmVOav
	zoHfhCDdjhYjlZOfTSHRQs1/lf9kDqY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796735148;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=gFApXsVPD/P582qtseMMKUThw2HX9q38yYt8ZZjQOE8=;
	b=vt6lXmAG5VFuX9iFbA0UOUSHsknCHwdT3HaR5vbYRHunk67z0Qm1h/QFf9vUVPisYH+sEF
	wrSOfsw5EJhEMojgejyHiLxq6Bn7yjU5gIhWRTf/xo2JlFkw65HlitMyuyeYHwHjch0Rvy
	6tG7b3+mq7Xyz1PJQMp0+XmaNJXVYJI=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=T24ly5Ql;
	spf=pass (imf11.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso2488779a91.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 05:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735147; x=1797339947; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gFApXsVPD/P582qtseMMKUThw2HX9q38yYt8ZZjQOE8=;
        b=T24ly5Ql7qjYe5IlE4xjLR522YpQb0NVhvsFUCsaZ1YGqMyE1xFUEzEl3doSTHrLG2
         P499VHNo4OqVccr5cM/i8svMIvkZVMUfVpwyopOg0MqaZX5slCpaY7SMyLtIoKaQAFAL
         k1tmxwDuBy9Q+YODv2XPvz/quSBcDKvor8TsgvqHU2DzS/rgwrmXhHS9j9GItCc6E/of
         HNjXwK10EtDghmVJt+DDCPiFDVzwTxqdHYs/uXHWsbAjAFQbxvqWT2LXz72QE4d2ef45
         L46fX3JvV0iP1vp0eNVNE+UdsaPEzXuSXhcy56k9S8JWVZLeCd4XV5QEtHD8/vGDqrnK
         bajw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735147; x=1797339947;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gFApXsVPD/P582qtseMMKUThw2HX9q38yYt8ZZjQOE8=;
        b=fUt8MhWhzyxFeqZcU0OmkL6qruxTVRhuiQNevv7Fa8Tz2urGo1txFemmIKY4ylaup3
         vkgyWJAFQ8HgKCXeFlWWAlT3MeJbP7EShiHazlhJHfBa/ofgH3S3vdjVGaCeXPKGAFqT
         W1KYNoybv4lSJCBB5W6eiFK+YHwM9vXXGCQL3m9on+k/O2qLnXWKtplfV6xk/r73WYpF
         Rbkam9+HkxsND1m4HNecl1NrC+3caMI1OHsb4v88lFm7ISm78FtcfVSN8SHpV5X06R1w
         I0cXC6XiugTklrmBdw7IhBeiF2RtWZ2VroamVSKx1iJ+NRnRGKQnXL3RofR0fkP70AHP
         AmOw==
X-Gm-Message-State: AB4q+uFp6N3V0q5Ns9bEDiURM1vqCEctTPkoMT4SmeC0xI5UVtGOJwy4
	bM5mVH1DWVD49gwITQgp01XPcPXRp/9fj/Bds+VpqMI1hx+WVfryK4b7
X-Gm-Gg: AZFdTZdENeTdbQOgJSCtdZheWeyxzsmCTenvmqBjfZt3AjAcP7z7PWEYpBhrlvjLaVt
	V3Gr4JREaohJdv519py8pCyIlXpyrrpXev99kRy1xOXBdzXIihMzEs/1veYRmHGoqgIFKhWqrtG
	0g+YjmyBllZlGLA+q2Boc+FMhzYAM/cvjVwAYy8LD+T9yYgC4nOn6z3Z71ZUvz8ukqEuuN/M6nD
	7AKOUlJAaPlNTvDXUziKefffnARQRc2PFy2vQEND2IQcN/XVQxR0tu1Ml364TsluupUNpuz/9Yz
	cCq4jSrS27C912tWOkCquo4SCs0iTgFCFcsVzAzg/Wd8eOj7RQTya0+9D8UaBKmZMu9nWcUIW65
	cfLZAXQ/VdYpGiuw3nkpYDcOOuqxcBrvHbOEssv9Gy8Uv9hQJUEy9cwXdf5ru2buWoAFLZJ3bX3
	NSJVugG1opFJ0fvUZ+mglE2aw0/LduueO09RoeIP0GRdHBol4g4fKs1KYY7G5arCehSWUOqiggZ
	5kx++kg3FvN70ZXYNeMnD/TCQQ5AeHrxfdPu61N0hpABdeWVAAz9JEBcAgCYsv0g5fHEUcG6C4W
	duohqK7AUIpoJoSPRtY2PUhUBDv04OkyjpqcTThtedXM
X-Received: by 2002:a17:90b:2f06:b0:3b0:9976:c1c6 with SMTP id 98e67ed59e1d1-3b5e0650b2bmr13006981a91.66.1796735147290;
        Tue, 08 Dec 2026 05:05:47 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235ac4d5sm6709645a12.15.2026.12.08.05.05.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:05:46 -0800 (PST)
From: Vernon Yang <vernon2gm@gmail.com>
To: muchun.song@linux.dev,
	osalvador@suse.de,
	david@kernel.org,
	akpm@linux-foundation.org,
	manfred@colorfullife.com,
	dave@stgolabs.net,
	nao.horiguchi@gmail.com,
	hannes@cmpxchg.org
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Vernon Yang <yanglincheng@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH] ipc/shm, hugetlbfs: fix size overflow in newseg() and hugetlb_file_setup()
Date: Tue,  8 Dec 2026 21:05:36 +0800
Message-ID: <20261208130536.291507-1-vernon2gm@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 979B44000A
X-Stat-Signature: f8heoyoxc6ksjg6hzqx6emb9ajhbgae9
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796735148-553460
X-HE-Meta: U2FsdGVkX1/LR2N2eN+bILz5usexm8c4L81RgyAvypZuCBQuAhxryTbQ+D+wKjj2SJ2dG246rFnUr/bM3c3u/dQiEk55fUQD94nhEnataVEZ1wD9FljYWx9/11N53Fc9HzniS7TnAh6xgC6MMW6OStMroTjrW+drMOuRxlVXUdsPBrcWnKjfCdd0+1Sdmf9g4Dcxpad6Of8RSyyEKDaOjq3t4ntOQ+idkB9K8OhqMaLzqScvfEJIzs+JF3HUWlqsIOpUhk+DWPP+L9K/c06gyWuJ1+Dk0SDZTdHcHSJjTxdjymsf7pGhs5UaWuj2lv+LFrwqk/waoWFVXZEObYjt3KMTi3Tsqeprc8H9fK0vh/NqOHfbQq+2aWPBLfXSy8inTfgrqKT+QDCTVkPcQaA5Bo9ZiBCBmyjUGWSRRTYZ7IqY3d0n1lwnuTXckdtWV1k6KQ9YjsdG0za3O/rrINnnyINDIEXmOhfRKZ9PfXwoqS9aAKeRo+8/CPnOIg8jLygUsgvr/Mx8pQUrGcbAZ/E2lN/jfH/krN26nWLGu38WMGAfJFLxBOdce2LC+bRgC+GV5j5cLK1S5SyeJ6md5g9+eV1SPvEXGw6teoxjWrAjK7VswXzMUDLtOJ3lhytVsE+v6cK9wPASNXTve16/2HqclXsdp8n0H4kBWbWlzfCeVBj+fJHvtPz8WRZqcFn6j4QJjhBVeINo8Hqkq3bz5SlplJ2iglcyzxHfIXX0IsWYagEHczXB9BGapjKljJBusj5EZgps3/hS1+LrVgEHcr6qq0nt416Jgke2FsPBLhA+6XY0CMtpfCAM8/ejbu4vs58Ex9XNgp1yKv3CJ3Kc3Qnk4qZg947sMGeuVuPCL0e6DNTYbyUu0e8NR97g1TweuhkRS1LQutxYO8/zN/kxlglRLZtKVueKKY+pPiZjQNCCXqbpyxlcVjPOQeBUYIbO4P7EHkEXk04AJeljmdMsQic
 EM8/hA+v
 07CpQa9U33Yhi0mumn6K8GQOMlmsDt52dmgLhrPnpzzACIXQTE/iV4QP6q8Bzi9xcs9m/c+HeRQAtmRKUO+JJmJar1/l4HJIxB8bgyW9Opvo2WiZsbDqEYpDrbY7Bx7aqOTYeNCyL+AMQ4yD6CbBjiSGliJ/zb3dSbgjVmvOG0zSAeaj47KMlnQD+EXmetHYC0/+z/lohD0MvglcyKPQP3AjSia5J7LaQ/LNjcBylx7zVWUvRkp+aJZQuRLe2l7m3Ih9KZMZC6mETnOK0QwfQLdZ7Q9U2EhrDnZ0eqMwYc4Nlka7ERCl7BWYoTnQ/dJsekHOdMboZ9sQCZLPqWswZq7c/oQyHMZWI/3YXmf6lsRwY1Cd6TsBpe6R+NRAzBa4FSQerIMnar51CYDyULVdk+qYAFUnkYiYCDlGw2UjKi5SHpbMYiK1zp5izEBrjFP/YLfDmz23zr8CdiE9jkE1Y8dXR2NJMQkww+wQqyp8KM9QUrJai81qsDaRf0llEUXusy/E4shb5PAiuxD0/jpbUqpJV5e0EKaYAANNu2AcQdsY0eTg17/FR7JB8FHM6utGK8Qdk3wLphv9as++ILIja6Gc3/Pc+MNu+Ne0OyeNJf4xnrv5PyqiXYyDStzmaniiR07Njnv0MaPqQsSBpoj6OPc2X0yJrRqOR1mh3KcmpNDHh7zBErg5fK81Yt7mDzD99MeI2iD9ND1F0UD1ENpyalMeGJpMOpIrL7ucSHZwnPTHniEtndNtVmXnhKQW8yrS9sh7yG5kVa51YNatJgXQNGQ+FZD8VIYlBUHPAyyeHRxTsSmjAN5Q35R6eOuQBFyY58Rn4r+Ko13l5SabRHuFmTj9VubYe4g27wD7v58/+qlkGuJo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Vernon Yang <yanglincheng@kylinos.cn>

Two missing size overflow checks on the SHM_HUGETLB path allow shmget()
to create invalid shared memory segments:

1. In newseg(), hugesize = ALIGN(size, huge_page_size(hs)) can wrap to 0
   when huge_page_size(hs) > 16 MiB (e.g. 1 GiB) and size is near SHMMAX.
   This creates an unattachable segment backed by a 0-byte inode with no
   reserved hugepages while charging ns->shm_tot.

2. In hugetlb_file_setup(), unsigned size_t size is assigned to signed
   loff_t inode->i_size without checking MAX_LFS_FILESIZE. With
   SHM_NORESERVE and size > LLONG_MAX, hugetlb_reserve_pages() succeeds
   and leaves an inode with a negative i_size.

Check for ALIGN() wraparound in newseg() and return -ENOSPC. Also check
size > MAX_LFS_FILESIZE in hugetlb_file_setup() and return -EINVAL,
matching __shmem_file_setup().

Fixes: af73e4d9506d ("hugetlbfs: fix mmap failure in unaligned size request")
Closes: https://sashiko.dev/#/bug/linux-839d5886-6759-40eb-860b-64bf7599f112
Cc: stable@vger.kernel.org
Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>
---
 fs/hugetlbfs/inode.c | 3 +++
 ipc/shm.c            | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index f83c85caf874..023fa25af383 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -1531,6 +1531,9 @@ struct file *hugetlb_file_setup(const char *name, size_t size,
 	if (!mnt)
 		return ERR_PTR(-ENOENT);
 
+	if (size > MAX_LFS_FILESIZE)
+		return ERR_PTR(-EINVAL);
+
 	if (creat_flags == HUGETLB_SHMFS_INODE && !can_do_hugetlb_shm()) {
 		struct ucounts *ucounts = current_ucounts();
 
diff --git a/ipc/shm.c b/ipc/shm.c
index 83ac223352ba..cb7b480a3a42 100644
--- a/ipc/shm.c
+++ b/ipc/shm.c
@@ -748,6 +748,10 @@ static int newseg(struct ipc_namespace *ns, struct ipc_params *params)
 			goto no_file;
 		}
 		hugesize = ALIGN(size, huge_page_size(hs));
+		if (hugesize < size) {
+			error = -ENOSPC;
+			goto no_file;
+		}
 
 		/* hugetlb_file_setup applies strict accounting */
 		if (has_no_reserve)
-- 
2.56.0


