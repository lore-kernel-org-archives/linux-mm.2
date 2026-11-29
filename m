Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51364606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 05:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Mb3bBR7P
Received: by kanga.kvack.org (Postfix)
	id 52C376B05B0; Sun, 29 Nov 2026 00:16:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4DD4A6B05B1; Sun, 29 Nov 2026 00:16:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3A81F6B05B2; Sun, 29 Nov 2026 00:16:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 97D0D6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:16:38 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 067FB1C4179
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:16:38 +0000 (UTC)
X-FDA: 85486996476.04.878517B
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	by imf24.hostedemail.com (Postfix) with ESMTP id 1560C180005
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:16:35 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Mb3bBR7P;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.178 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795929396;
	b=JQilinm4i1YvCPbLr5LxXo74cnN47Z5Gz9+hdUK5kUs2K1G34b6eu1hz2jy2Qy/b9vp23E
	shhn4DZTyKu1nIDeeCF07ff6j0+VSQDD+Vp2bT24m4tpjYTM/YpYMSD5Yws1Lxf7JHfEHW
	gUznnz+Fr3NHLh0SEeOVUuVWlmkzXgc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795929396;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
	b=dFFzSvvU82kAElWPOTdigJjYXVWPoMTWDOVjgA3W4c371vetP0Quy7JvN3N2vRpKG4sOoJ
	bUxTj/KODA5u9c8wslk+KBNdcX3aGsoOHLG8nIGGHP8nEZ2bAuAjcc8h56mxDqNihT/Jn9
	yBiAWiwiraENiCtJPEDn+hQNvtokiCk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=Mb3bBR7P;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf24.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.178 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4d07494b0so98806337b3.0
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 21:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795929395; x=1796534195; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
        b=Mb3bBR7PPsO3bH8/owVPcdjToAVrcEH3Xg8b+bnw2pbeKYHKyNi4Qzf0KDM5OVUGPc
         q02yY5JgRZoWzI9J8h4Qno69O2XkdEdz6uQHWdkgmdBRazSKDWxeVSWDs0gpXv/hP0KK
         QXqiACeEEnrmVSXTxEvKKrRFiUQqBdEKZajE8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929395; x=1796534195;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L2DZT68uAihI9/8StpIcHM/fogAanbAqNF1vpefgI/I=;
        b=zfGMDNNQWIktY/TEoDUx1/NBAs9eJ0y0GvXD9/vVijKbR5fCcyYkIjMROy9lAHflKx
         q6bcpo3R8UTAMPM8J3BqIWtWLBaqQHI+WDIjkltIlrgfzlo0QHqnk19tLi0jm00kYzcu
         BMPvNTob44O0DM4//CkIWIBplR3bwc/V1rnfU2pizv7FlVCRebRS4oJvm2Dmo7um0US4
         cdPjJneM8TpQ1r9Xr8OqlpUCs1fWRX4oqn9U1WOFisCnM3HKADrN3LI4GIjwVnrH8osA
         e+8uR9lT6UF05fL4DYQZnWEsGpVQFZEFpYSrscGOJ9DiyXDfsQfAmU0FiXk/T9WluJIP
         1Urg==
X-Forwarded-Encrypted: i=1; AL+hErF8N5VEhZAzedNOSJlUpAwtX/FigTQmV58uAyfMnjEiPlta79SdI0XP/f8soXtIiD1c4XyMIWynZg==@kvack.org
X-Gm-Message-State: APuU4Z854EuBmbxeFW4tEKo1m8TH51iiOSVdylwTTRfxpmeOxbdQqps0
	rg8H4qFeVTL1vKYJISiGJqEy3Cc/dJ5OU7nYpP+B7Z3Yg/cACXfpFUBq4kT03DYXMng=
X-Gm-Gg: AZFdTZfHwq7BO3o3F74wZ2h43gW4tuuw0jb0ALy63F2/+gl0PGNa6pUW6lxPF0J/tye
	+BkGdHHcqWtEUVefS8xDA2PaSLUC9lZf/hi0lrykLcAF2vasIEVunjwkzfOKmYm4I8vHAzQFW69
	d2Bh2lCuKiBoIAKEjnsdl5feaiofvkvd1EvITt2HxozB7f+uIpct8BlfwLhjFIHAeZ603O9op+r
	Kuq2H/UyH/1TohiVeFxMLmRxYv45s7wk76MxFiwn8Ug/d++iJ3n1Q/mcIWKEOI46Wm0aJq7UyW+
	6CaRDzhXXwt7HdCgWFui99ugYnsSFHMtN8rGllCIZWBKa2k7v+CoK4W/diSfmNt9GbiohAC71V1
	eMToXx1mmv0UUoL6XJh4K/J2Ue8YbzjELwx3RnXwXa/Z3VT825eKHgiMJEZRSRK8GsClQKnfHG4
	QSPNvi1yZZqDLplBTLeR0AnFzL0RLFd1xNePfvPLEscl3EQVd/arJyUhtqYQvIVpJkxMPfcsWrV
	lLaoSZdB3EdGrfEwXiVW2VIiH5ygxGJrsaxXKb1UoeEm96lvh2qw8mWPsKDa0rqfZVBNVLPMp80
	jsxDyG+JTo2qyuw34pTVNGNzMeoVAxYXYigs+Uihqk0L4qbEv6DhfTP5DB3is+hZxlEhjUjCzRo
	7A7iieUlLKZ4vT1rVmXy5suErS9C+vE+2WUlktJcHmMbUG05vnXnTZfsYzsS4w7/4UQLqYV/jpZ
	NHc/0Tl+80GC1ErGy6Yc4UJD6B3GyZYltmGZbyKC210/727cfosc7CQ37euxXDFljAsHoSkfgAI
	okx/yVp4Slm3ue7Ghmp/N8=
X-Received: by 2002:a05:690c:9986:b0:8b4:c8f1:666f with SMTP id 00721157ae682-8b52047a8a1mr106267807b3.17.1795929395170;
        Sat, 28 Nov 2026 21:16:35 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5203325adsm114089737b3.37.2026.11.28.21.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:16:33 -0800 (PST)
Date: Sat, 28 Nov 2026 21:16:29 -0800
From: Chris Down <chris@chrisdown.name>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>, Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <roman.gushchin@linux.dev>, Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	"Liam R. Howlett" <liam@infradead.org>, Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Matthew Wilcox <willy@infradead.org>, linux-fsdevel@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org,
	Kees Cook <kees@kernel.org>, David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Casey Schaufler <casey@schaufler-ca.com>, Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>,
	linux-security-module@vger.kernel.org, Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Eric Dumazet <edumazet@kernel.org>, maple-tree@lists.infradead.org,
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Willem de Bruijn <willemb@google.com>, Mina Almasry <almasrymina@google.com>,
	=?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org, Niklas Schnelle <schnelle@linux.ibm.com>,
	Matthew Rosato <mjrosato@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, iommu@lists.linux.dev,
	linux-s390@vger.kernel.org, linux-sunxi@lists.linux.dev,
	linux-um@lists.infradead.org, cgroups@vger.kernel.org
Subject: Re: [PATCH slab/for-next v2 00/14] mm/slab: mandate SLAB_MAY_ACCOUNT
	for __GFP_ACCOUNT allocations to avoid wasting memory for slab metadata
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
Message-ID: <awu1LR649K_1PMrJ@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 1560C180005
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: at1u6gths8rh1owe86gebyjsn7fgey1r
X-HE-Tag: 1795929395-511942
X-HE-Meta: U2FsdGVkX19Dm5sd/9V2A5G9hi0WnHewHaJ3YqAC+MDeNWlG2nBuY+SaygXFBTtYWIVzX/OzGXdIPv9cwTBfR4Qx9xIUbvNBJJfWFiaG2Ixgv5X818Vz7BUk5ArHoCLvSYU6yOK1dxlwmNRlvPuBcRsH5CrweSWou8HLK0yIuMiDeMzniuLj1a1SQE4ebEOq37A/jZqC2Ql4TmH2ADOYE7q8wQK7WRKH4Q6FRW/x6pAcG7KgQqTOn9K1MKDuafhQYukQQ+TMdz84hTcTZ6f7pkgcU/24aW18g0q7sNEIfaYUDns2D3rzxWf7Qz9oBK4lCB4WfE7S4cN1kKJzwnJVfzvIoqwCiKwVKOxC3CHhkA1xERHNDhcRzvbglYhyu449R+OSC0y/wWzmq8Hj2/K+6koqX2rRKBzdxw8zF73GYXLbZKEhFW0gLcz7FKUbS9IyuPP5Ff2VA8h4Aafir9zwmNZC6LDCTMhUa96WCv9AJrwcCYR9bl3B6D6NCsEK5P7WDWi0etvZ6pYKKhGiSeZSJ4UwZyHpWB9pjgIYyFKLohm5gwN1GTsRAc/+Pi5Ej+UgxvSiTq0/mdx6Qk8lmR977sXPVmlGq2kz/qOVOgsZ4sJMG9oJLUR+PHPfBusD9TJ5MUMuh0OahpHEDcK/HLFVaWLgWXhSfoW244kBLOPdZK815Bnp3qhrBP2bMDv+l/vP/NWWLnPWrmaUD8mWlLQe9LY5gPRL/zkjkVrTtJnS8s6UeIHPTPCp/wvXIyJBomKWJVclrSz4oFygcnpaOzWQ2cO+fLfEtpmm97LZfQgM2DGZEYX4mg9bUCaXeV6ScInrBHdb2kIwwQzBjd5M3puQp3lL/+rzumfFDadtRRSD+O3ow/RIfMz9Gi6WgiIGtdq+QycpcngHkMh607QNxEAcK/HsPY2vCfjXL/sE1OpqQBV+usj/g6UMr80EO2K62CkeuRF7loHKI6qMnklA20U
 57/yozCW
 QkNDD8EUzsAGQyuZDJYm9jjUReMBIm0pheEoROcRRP2UnXDG3Z7hX3pOf4D62GVwHE9krGmWZL12GDalRxTXkcjWoY8ZMK7+8uS1Yyt8ES9aEfeUdX3FaKzgJsNiDqGokzB8cbLDcjwIY6iO/eDS7IJiaeHG8tXGlJ46H1nWUDnsUkMKtIFENYcyVysz3f3EYxTFnCE56K50vAbQ8vx+0bjwr29r4HnU3UwgxDYDjeXR4VauF0J/2m26UtfaZbJlMOec8iLpBdeBwo5UkAK1XmCPwOTDHv0C2kZkNoafEY561VCdBfjsXeIJ+BDUpB1xMkAIoPL/pQ0OkLkM7a7awEtXqEZL7RONknqAPJ8dQboTXsbRCzd68BNcedI9oXYAiH7VpinUuhMmuKT4Vbxw7Vw6era4jyzgDFiK7bltaiUHDSWkT621pl8LOKoy3SORgYuMGgZoeIkZcBe5vFSM2AygDKNUonEPVY2JN1TI8+PLUAloDq1lbUQ4FIo9APv3G0WIZfqehIWN5eKsXVlH9BHFh8KbxGt9vXZDSuly7Iz8+6x40WbUyjMZ9f6p8L6aDnx/y8z6ddtiaNHxPFyXSomEuiuFFfyANABFK5DvkLy2KqmpTRsUpmfsvZZIHJurGccZjf9eJbHsE54Zy5xWBmFW8p0y7PK65MfFgCHXWQkIh2v26jfnweiB4v2zElA9SdCvnAZkmOZ9XlRBuYYLe3Rdg76p3Rnw2EhnvLBiq1rDB1vJz/oHGmfFu7UIylR1lWke023TKu3GUBhs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Harry,

Harry Yoo (Meta) writes:
>While I tried to make sure the sweep is exhaustive, there can be a
>missing conversion. However that is not a correctness problem:
>the objects are just no longer charged to memcgs. Patch 13 adds
>VM_WARN_ON_ONCE in __memcg_slab_post_alloc_hook() to catch such a
>missing conversion.

This series looks good, thank you. But in terms of documentation, I
think we are a little bit light on where the SLAB_MAY_ACCOUNT
requirement is written down. Right now it's only written next to
SLAB_MAY_ACCOUNT in slab.h, but with that it's likely that people
adding __GFP_ACCOUNT won't see it. Could you also perhaps put it in
the __GFP_ACCOUNT comment in gfp_types.h and in
Documentation/core-api/memory-allocation.rst, which both still describe
__GFP_ACCOUNT as enough on its own? The comment above kmem_cache_charge()
also still says that only KMALLOC_NORMAL objects are skipped, so that
could be fixed in patch 14 as well.

I wouldn't block on that, but it would be good to improve this. I've
looked through these and am happy with them, and have tested where
possible so you can add:

Reviewed-by: Chris Down <chris@chrisdown.name>

For patches 1, 13 and 14:

Tested-by: Chris Down <chris@chrisdown.name>

Chris

