Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 687E9606A33B
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 06:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=hBXlogdW
Received: by kanga.kvack.org (Postfix)
	id 8998D6B05CC; Tue,  8 Dec 2026 01:39:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 849A06B05CD; Tue,  8 Dec 2026 01:39:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7385A6B05CE; Tue,  8 Dec 2026 01:39:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 0CA856B05CC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:39:34 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A4BFC1C469C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:39:33 +0000 (UTC)
X-FDA: 85519864626.30.E07FA54
Received: from mta0.migadu.com (out-247.mta0.migadu.com [91.218.175.247])
	by imf31.hostedemail.com (Postfix) with ESMTP id 7EC6520007
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 06:39:31 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hBXlogdW;
	spf=pass (imf31.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.247 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796711971;
	b=3up1xfZAvhhb1dHB4th3bmA87PF53vEnXblHo8fDWeQVN+i9XiQlsT8TLtb1zxBKNU1Doc
	EgzYLmAjq7qduFMezo1cJzrJWlvahsx+mSU66Uzc9dclolS94161Zmr4/GwSCv0hUyv2VH
	8Xl3lZs4jhMT4GNYLAUU290LW2mLWXw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796711971;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FqgNXjgadKg3obO2ZO9GHJNB8AyeiwHtaFQDatp55FU=;
	b=WkuptprExyMWKj/1TYd6bh3HbTrmUeWDGbH2iP03A1Ci/IlIjbQPKB1affv1vhiPl6+Ffa
	mnqxM9w8xpDQL3Z8TiCa+3QovJrI7SNnckA+x2LRGJKuPyNhFdgweGpgYZj6i9f9rpz4Dj
	cIxqUnYQDogCR0u+lT+e+rMpAAX/2JI=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=hBXlogdW;
	spf=pass (imf31.hostedemail.com: domain of baoquan.he@linux.dev designates 91.218.175.247 as permitted sender) smtp.mailfrom=baoquan.he@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=Pl4R4DY0QNSDSWC18sDt9L4nehF9TJlZjSAh27XAaFY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796711970; v=1; x=1797316770;
 b=hBXlogdWJLcMkn0vSM1qdfaAHp7n5CN3rvUzKBGuGXyYAJedZWENPgJZqSdp3boB0UHWDRYQ
 tBW39/gK5XY1LKb6YuGmvcfUpzTIr5iaCi6sUKqWOBq/tKtjVrTT683VFZIYBiRZn0GZl/RPoeJ
 EuGZ/5b589VtfVyxE5B6U2GA=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id ab9768c454431626;
	Tue, 08 Dec 2026 06:39:29 +0000
X-Mizu-Trace-ID: ab9768c454431626
X-Migadu-Flow: FLOW_OUT
Date: Tue, 8 Dec 2026 14:39:20 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Barry Song <baohua@kernel.org>, "Harry Yoo (Meta)" <harry@kernel.org>,
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Meta kernel team <kernel-team@meta.com>,
	Linux-MM <linux-mm@kvack.org>,
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>,
	stable@vger.kernel.org, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-ID: <axemGIlNOCLXtIkA@fedora>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
 <CAGsJ_4yLKOUsYWuDekqLVFcw9_W3BRqYYaXrwdvXM9UoABHi0g@mail.gmail.com>
 <20261207220721.d233851aaa3539032ef61eff@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207220721.d233851aaa3539032ef61eff@linux-foundation.org>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 7EC6520007
X-Stat-Signature: uoh16x3spubgciansqn3wn7m163gxeqm
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796711971-972804
X-HE-Meta: U2FsdGVkX1+jemmej9DBt171oIi0GZVrlNGrWheqsPhhFJ3IcKATKnrzMU29gj6zwJsAjoXXuQzfQkgxXnjtyQ1XdlDK9cvjCXLFazXXL0+QVDb31WNvoHob0jRgPgWQ+zuFBbBy3/3lMUpwREjkEXOOLxHx44zfRlIxawf6SA8/0EU2EPTfxRBYOFZiK9aeP8noEt6PaZgC5dYCwj56po24szdYONgPMY+tZTZv52PnaqPMMB9Vk33CWO1aJYvENOR8OLFCrFWUdvgMiRZ3Q3vtBOkwzdpf3og0J85Q7Gupeo9bb6luhYp3D0pn8A/KG+AobGPeVZmhkrY2fUcDdsSa55kLLTbwkVFVeblO2J1yTrcBoGOq/IJToyLXsPWGpA8KjFNj0trbrWwbCk+ijbSW+7qFhh5YaRlOs5w3GnHN+ciAaQaAgaJXbCMAVcwZS3dmn5setwzyhRZYrYEQ/Ia5VmYkTnu7WkFtWtN97sDxdfnKBnxsC0pmloOoNMohknRNbF6i+r/c1z0sjvcL3ptpC3Togic6RnEbI/YNKbZ2H7wKlov7IDeOeYAmyB5tMEghD7tQ7NS+fzGbpN6i2pERA2TpVHufkRc8Vao8vc3H5zXPFgiecPsUAM/xaayiNehUwRMQtRx+myykf3t0R9ksfNoTfucJv/eU/wvXJph1n81lQTD+fCmA4vpZSgb/9mxeC+YGx5oKn4ZkNYzImm/1ucyLrYFumJeN+O2de7vlqh4ANpE4n6Xmyt46MAA+9HasPXtAlZKlHbTKmq74YWdEUeWErEvb197EQ9xkPm4UFAUMszsNJf6+URKu1UPKyFdl1jtczpH367458zOeKKNnXkVBiCq/alcScuv2dYlCi2H8THvor7Pm1xt75wPGI7r0Jx6548FII75mRsLnsn7eKukspCboawp6XnaiBeP6wsQVXjVusqeK+cBIFLsxrm6qX0s2Modkf32vM/e
 XVqOhpjN
 PEjnZ2eDhxu3GKYnXk+133Cm0/+tV/iQ3qgjmGMTRuzDHFCUl7Hqd9QBu5ARLiR6LoRRuywtoJH4a/uyQnF1vqGcjSkxcPTukr0dyP3CA48jdo+hCejRjdlQUZPtUT7Y2D4bmlw3zZ+nE3cAWonL2ek1LRTZbBIF7keyqLfYuQhasOWoEinWo8iTL1hbH8VVXnc+ENfRLTRjLbpEybDSNyvvpz27936MbFc/h/s5/VkSr1zE59hxyfmbZvi897rml0kyQP6EXLxEwG+/sesEwLhwak0oqlvSvCW09FkofYMqVKiA9xGhZ43pZhh36Pnj7c52UheG4Jz5f/3VHZ02zS2nI2uN5tfDOunIJLxSSO/ofiEirI88+DwE1uGmUODs7TBzMlHdhBFMBrg1YGSUUHEpakLJkHQ0E5HSfTGRweGWsvIYzpgX3F/HmjnAGoTsI4dmuhZm4CUivQZhDKiqlzNuvaPF2zji1GiG8UYu3OTnquCWWEh/kxRiwNInXu/qf38ELuRFd58UR5mf5C2SeYNYnZKFXQ2Ww8QyTMY7aidh5eVfPU32ojAp1+RWJEB0Ypcok9IbkiJ9rGClgpf3nfKXzTV4Rn4hwHNUsKfUAmqAyo1HrCdaTOrwD2ZYB9B88Z40C
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/07/26 at 10:07pm, Andrew Morton wrote:
> On Tue, 8 Dec 2026 16:22:28 +1300 Barry Song <baohua@kernel.org> wrote:
> 
> > > ---
> > >
> > >
> > 
> > Hi Harry,
> > Out of curiosity, in what scenarios do we actually need to switch between
> > MGLRU and CLRU dynamically at runtime?
> > This has turned into quite a monster, with tons of corner cases.
> 
> Very good question.  Claude:
> 
> : You asked this in March [1] and so did Michal [2], in the thread for
> : a6a8c087dce0 ("mm/mglru: fix cgroup OOM during MGLRU state switching").
> : What I can find:
> : 
> : - Server fleets which can't reboot to change it.  Yafang said they are
> :   enabling MGLRU on Kubernetes production servers that way, and want to
> :   turn it off again where a workload gets worse [3][4].  Kairui said
> :   they keep a fix for the switch downstream, as a fallback in case
> :   MGLRU doesn't work well.
> : 
> : - Android.  init.rc writes /sys/kernel/mm/lru_gen/enabled whenever the
> :   persist.device_config.mglru_native.lru_gen_config property changes
> :   [5].  That is an experiment flag, so it happens on a running device.
> : 
> : - Distros which build MGLRU but leave it off.  openSUSE has
> :   CONFIG_LRU_GEN=y and CONFIG_LRU_GEN_ENABLED unset, so its users opt
> :   in through sysfs.  There is no boot parameter, so even "turn it on at
> :   boot" is a write to that file after the LRUs have pages on them.
> : 
> : - What it was added for: a kill switch for when MGLRU misbehaves,
> :   354ed5974429 ("mm: multi-gen LRU: kill switch").
> : 
> : So I don't think we can take it away.  A boot parameter would get the
> : distro users off the live switch, but not the first two.

Then add boot knobs like lru_gen=on/off for distros users, keep
/sys/kernel/mm/lru_gen/enabled for system which can't be rebooted to
switch. Like this runtime switch will become corner case, we can
better evaluate it when tuning or fixing.

> : 
> : What we didn't settle in March is how good the switch has to be.
> : "Works if the machine is quiet" is a lot less code than "hitless under
> : memory pressure", and we have been moving toward the second one bug at
> : a time.
> : 
> : [1] https://lore.kernel.org/CAGsJ_4xA3tApXCs2S-sZh2qA9RK_1masQ7nb1NYyCHXwnP9FAQ@mail.gmail.com
> : [2] https://lore.kernel.org/aaW6UwI1JuXIgz59@tiehlicka
> : [3] https://lore.kernel.org/CALOAHbBRBot0EXmzPNb2zpgC2GV5NfnzAZuosTb-iygjaw3U=w@mail.gmail.com
> : [4] https://lore.kernel.org/CALOAHbC0XbvG4OCy94j+ZUyTZt65QB0Y=p1UwKvGcsgcWKy7mg@mail.gmail.com
> : [5] https://android.googlesource.com/platform/system/core/+/refs/heads/main/rootdir/init.rc
> 
> But this patch isn't only about the switch - it's also about a zone
> losing all its memory before the child is reparented.
> 
> That being said, the patch is quite a pain for my merging and
> scheduling plans and it seems to be churning around a bit so I'd like
> to pull it out of 7.4-rcX hotfixes and into the upcoming 7.5-rc1 merge
> window.

