Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4AB4F606A33A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxEbowyb
Received: by kanga.kvack.org (Postfix)
	id 4B74C6B05B6; Tue,  1 Dec 2026 04:19:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4674B6B05B8; Tue,  1 Dec 2026 04:19:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 308496B05B9; Tue,  1 Dec 2026 04:19:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 01F8B6B05B6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:19:32 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 744D2A0DCA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:19:32 +0000 (UTC)
X-FDA: 85494866184.14.9873CF5
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	by imf12.hostedemail.com (Postfix) with ESMTP id 8F2314000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:19:30 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HxEbowyb;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of yphbchou0911@gmail.com designates 209.85.215.181 as permitted sender) smtp.mailfrom=yphbchou0911@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796116770;
	b=T4ACfQ/LzWt4bT8XyaXVUZa6OGwKLR6yFeKdFvuBpTF5VSlTj1SxpYNvg2PgtDeQ57fpw3
	tyKvugqZEsx+FsHo3Ry1C2uu/e6emAQRZ45c2gMiQ9PSek+O0JciSBOXLGpf7pDm4eAyZ2
	BHN/wEF8LotAZv8D2Y063Oa8PupjOns=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796116770;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W73QzWzSo6w5hYykV/5V2+7Zi18qlMjn21tkwetUF5w=;
	b=drYdHv75ENYKv4BPP/EGqureUrfOtKJJ76Cv1UeocbsFAtOt/9tIDnc76S5Ejw5nR+RuUn
	hsst2N+SrHBOZe9XPVVxrQHlGf5Ela2uvw8ptZrrWlwc2b/3K+qJ157K3yySUyfbFLc/vm
	DsgccGDuQXJC3O6n9IuDMSQMGeuOizo=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HxEbowyb;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf12.hostedemail.com: domain of yphbchou0911@gmail.com designates 209.85.215.181 as permitted sender) smtp.mailfrom=yphbchou0911@gmail.com
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cc758830601so8304147a12.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:19:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116769; x=1796721569; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W73QzWzSo6w5hYykV/5V2+7Zi18qlMjn21tkwetUF5w=;
        b=HxEbowybPNyF2QiAHTbwUV0rLjzQp9IVBBjBB+zMm50+Xp7oHWH58IyO6kaZ/3a16p
         yB1fJrnN0P53NrOYU4eo3DO6lcrPWX6vs8KrkJ4d6xJ41/i3BecYzBEO8/jX93sk0BQQ
         kFjE/HvZJsdRA2oY27CgM7gPHwyCe6pChbpHraz+YNz8a2MHfliRS+QPWgqM/RmKNshL
         btkjwZ193oQcwLNauzKR53xsatBU5F6ffHNUbr73CunB2G98cyJyhhOUuQIPhgwPU20s
         2AIXAb5DBJ3rR/J0U6z9Uu1xJ8c5oMJQ2Jp7fuGkto/nG31WN7MU/DtfD9BC/geZe01S
         Ebrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116769; x=1796721569;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W73QzWzSo6w5hYykV/5V2+7Zi18qlMjn21tkwetUF5w=;
        b=TNkiRN/gPyNO870wm4fQ00b2ZH98t1K1NJ0ccFyf+elLsa6ac6267lyQC3vroFbPX/
         8klxoHONwI69YJX5ZTG+TBoEeD6EZXUbaN5uef6uTzrKzCVYI83Aq8PcxBmvcj10lW+F
         ysMtohOfw3eH7tgzTwXs+GvWYkp0bGru5bCyCWsr4Rf2ei9pdCkBV93vxm61efYfXPn3
         fkDubQC8SiiXcWz1NncWdjK4pPngPzahKyj+rpgMefDCymG7JKFF5z3M2RBNr+DCbxNy
         KHrscmytNsSvoIUY10E/RBFrlDhpgLvn7mr1ekjAuxr0uzSgXK1tKILy3vBrtBR26QHZ
         +gUg==
X-Forwarded-Encrypted: i=1; AL+hErE10RW2413haKRQ6m/71iEzEJhq4ghKJIBZntWuFTQAzllxTUu5WP1oVMtlqm+8J7xrY1UpH09U9g==@kvack.org
X-Gm-Message-State: APuU4Z9hCjioM1HuInN9aD4h3r8duP6kQB3kF4e8nYTjHNv2pxX0/4El
	MOulUFBmf3+2TdTjzdZc+qhQXsi8rnh9DoOlEhxVSuB08UiRuiAL+Psv
X-Gm-Gg: AZFdTZc+J3IYt8ULZa6gPRJaZflMRXE5mIDjTuztyxzd5JYbV1McFi8BELDiSTEO3AY
	Dm1iTlXJ+caFRDo8tJb+6VqVMBg9nQob1301VX/YrqD1ub/8kSO46VtZ3uG0rNy+5I0p8mjuNBY
	Jq9kZ0T/bcz1iaJsNZoFqc00Z9No7UeUZBa18uhgahLFQ1teOb/c7SvvfkALyxTRqKcBYWuHjVi
	qhTyXE6IPzWWfvt0UVWYJct4iyd5kmvsh62qdF9VkCs3oI9OYfdjI7tv1QwuoAOkQ3I5xYRepUl
	x5nSGRgvVV684BjNMGVTFkPAlPgv/QaCVVDOThkseSpc3I6rkceDxtOHKy3vbfoyFpbhJ71TcVm
	qFHybzb8N52eseed8lL7StLK/OdshvwVHjoceYwDfQCB64FEaonpjXPvaecPyi2rTkv88QQS4E7
	TE7MXNf3C8YCs4Vp2ogpkoSt5Nz2jNsRGBG99TTuYWMs1xLAVyJkhB6Her/LNlPJh0MJJ3V6sXQ
	xe/1y4q6CyuF2KwTSVzTIBaqgXOmxZLevnPyRPb5TBISLjqhuNFrxUSYyO28yYf3/Nb1hxtxrzo
	BbuGb67tHnq4CHR4k+f4GIXuDW0iLdfUb+Ytz4qxLN0mM8VDNU4RaV2TPP8/Tjp0H4yEa9YJs6R
	q9J0Y/IKHZpvTbvbGj3xr
X-Received: by 2002:a17:90b:4a48:b0:3ac:97bc:4c7b with SMTP id 98e67ed59e1d1-3b41c8fe3bbmr38560679a91.14.1796116769262;
        Tue, 01 Dec 2026 01:19:29 -0800 (PST)
Received: from eric-hp.. (36-225-94-109.dynamic-ip.hinet.net. [36.225.94.109])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm63580544a91.8.2026.12.01.01.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:19:28 -0800 (PST)
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>,
	linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Mike Rapoport <rppt@kernel.org>
Cc: Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	"H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	chengyang.chou@mediatek.com,
	Cheng-Yang Chou <yphbchou0911@gmail.com>
Subject: [PATCH v2 mm and sched_ext/for-7.5 2/2] sched_ext/idle: Skip nodes without CPUs
Date: Tue,  1 Dec 2026 17:18:03 +0800
Message-ID: <20261201091829.16311-3-yphbchou0911@gmail.com>
X-Mailer: git-send-email 2.48.1
In-Reply-To: <20261201091829.16311-1-yphbchou0911@gmail.com>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 8F2314000D
X-Stat-Signature: p6a7ww9nrr49ao4mawsspa9ozsnguatz
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796116770-347210
X-HE-Meta: U2FsdGVkX19Yszuu2uhj5d5qIacBgMAGrQ9wy8SUHqrxXXbggIQ72OhRhuxtH5/k7dJlGkYjfMZkrqRT1ffXjwOaTGC0BqlWTTaqRVZDuBiEscGeFrpSDI3M9tqIfwU6W5yj50Mlqfdz8hoWxis5GFhRb+5vOKqV9PfGA1IidF91qC8utwLZUI8AHGUdFpFOj5uL6YcTOjyGcCfEABicpoQp0zwoe288lXYCyQO4QhGVSKOIHVH/YaPMBRcvNoTveCXMtwBqbDkas9TpjZ6weuRYU7IqMEO9Wp5OlWCt6D7yNoDlhkC7mtpI/HoDdP1zUjMVEp/2JfFcocZnXUyz1uIuo4wjEMhbPz2r4qIZtgMgsY3LZaD/ccejtj/KXH1h3R6OsJVals1f3j0gwZKS/DD4i07b/VZP0faFh/JzsihWaN5JlclR/6O8JMu4hRHHz6WXjolLyVZ82qSQFaIHsfmlxXMOeWO9Kx6j3n1tZ5sXuF53MUI1gQuZ6KsVV0DT4tkGSi/ZvwS0j0uAyt5N+g9m5fzEadjpDA3xmPbHn3tderRadTTQJvr0HEe2D3pkt+jgszsb2riZ61D6UM7+Rbo9R1E+MrYd4LeSOSPXygleFUWPzssIoqxdRn1f0lgEbMrxvSkCVtc5G5zcVcawwPdpJwREnZEniIzsZvfvGyp+rx12c26wBiDO18mutSRvC2sNV8FV02OhB/yDbTZPAJxF33xYbaXEbsjwQosbcd+fxILHm/pWA4/6aRBFogZ1S1uSpBAK/4H9qSK/D1uPSDuHWCAxnSe/IA0qCt0J8cOpwygnMKmQGCMBdbKpnB8PFRvbUhE56X7lz+coD0XLKvRyY4+n4EhzCe/BC8Ep8VC46X9VM5l6RIn6yKrXVfMvdt/h5YvOcYL0vRuG9MMZQow7BvvMehJQe1VhI9k7reDPyrG0AXnH8eIr3iQhfg0WdKit2XniqnCn0u49bS+
 JkIl9oBd
 jwDJcfdKZClVeWgf1GfLUu2FLFfz/+Z7Dws0H2SIeZG8FcaArnSPdvZ3FXTRgjdkhOGAbOQbvrlYiwjAlsaexRlwrp8cxsusA8Pv0kLm4TCs/m5yDH4d7OcfIDks8ZgRoWOfoReJi6LY2T46jaj+ODd1JyHDS8dfdNO2Kp92ez3hlY2cM9WUGBTqH4DwusQomRS8n2/NLUUCnc5AW0VkW8DCgeuR3Wbb5cjQY0B6dQQAhCn7yimK0RKqNy30efg+QhHpv3e6io4T0XpIaiBiBCCQtSz2NENXHS5j7ft910B6cY6xmk9Y4h/N1eSnzoyo9M75WKplC/t7piyNZJHSo8UCT85wk509Bm85UHqKTOIZGKipE2UO4aOpIgmEWUcwAZdpYJYAsoV3PM4ekBGN2S5aQItRGp7RGsD+Q1yNZ360mnDPHNJy/klVh+Vrvf2FZ2O8NVDaVC6ClU7sCxB5wEmwcx5bf7umv9UVf09g3H+Y+PaRNRpL+FTf2hbIKhKNJP/EqKHPI/QJZL+qwjChka5/2n3xpkNO2UQr7HQNNZ5DQ5PV6dKUHAEsjQOkmFEqpZ+V+AM1oWEpSoLXUxZHgiekDSdwLAIXdmJkj6+Pcs6uXlFaVdJhYYwAbCH9aa6ccAhF8b4fJK2kgVzEi9jF+iHz+bqk3m7lyB8moYBKpPLcq+tu4i2C5+qr4O7PFsiPed+4Dsp9Xm4SNf856C9aYcSLi3HfuMdOS4aLY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With SCX_OPS_BUILTIN_IDLE_PER_NODE, a CPU is tracked in the idle
cpumask of cpu_to_node(cpu). When the starting node has no idle CPU,
pick_idle_cpu_from_online_nodes() walks the other online nodes in
distance order. Nodes without CPUs, such as memory-only nodes, can't
have an idle one, but the walk still visits them.

Walk only the nodes that have CPUs.

On a Raspberry Pi 5, whose firmware adds numa=fake=8, the previous
patch leaves CPUs only in node 0. Five hackbench -p -g 10 -l 10000
runs under scx_simple, without and with both patches, gave these
means (ops.select_cpu() time per call, run time):

                  global idle cpumask   per-node idle cpumasks
  before          135ns, 7.39s          484ns, 7.49s
  after           139ns, 7.36s          141ns, 7.37s

Suggested-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
---
 kernel/sched/ext/idle.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/ext/idle.c b/kernel/sched/ext/idle.c
index 922fbc3065cc..1e7b26869e8d 100644
--- a/kernel/sched/ext/idle.c
+++ b/kernel/sched/ext/idle.c
@@ -168,10 +168,10 @@ static s32 pick_idle_cpu_from_online_nodes(const struct cpumask *cpus_allowed, i
 	unvisited = this_cpu_ptr(&per_cpu_unvisited);
 
 	/*
-	 * Restrict the search to the online nodes (excluding the current
+	 * Restrict the search to the nodes with CPUs (excluding the current
 	 * node that has been visited already).
 	 */
-	nodes_copy(*unvisited, node_states[N_ONLINE]);
+	nodes_copy(*unvisited, node_states[N_CPU]);
 	node_clear(node, *unvisited);
 
 	/*
-- 
2.56.0


