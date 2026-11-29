Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6622606A329
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 05:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jKGzC7kW
Received: by kanga.kvack.org (Postfix)
	id C103D6B05B0; Sun, 29 Nov 2026 00:51:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BC16B6B05B1; Sun, 29 Nov 2026 00:51:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB0906B05B2; Sun, 29 Nov 2026 00:51:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 72CB96B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:51:37 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E014612029C
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:51:36 +0000 (UTC)
X-FDA: 85487084592.14.ACC3E01
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	by imf22.hostedemail.com (Postfix) with ESMTP id 27862C0003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:51:34 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=jKGzC7kW;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.178 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795931495;
	b=MjX/aaPyYEp2tPo5WF/53Wq90GSPODbTyxF6YGKhRffgQDUP0Rl1hytqpbJE3dIC3/ASF2
	0Tf1hwoLnjPKtaLCDVhc+yieVZYi06oOW+FA6/r2fX9pPwTaC/iTZcgtp+UZ7lR11aeSIM
	YI3+H/tl/VARBFchuLAWIzJbWHaFpS0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795931495;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=+EHkK2WWoQQriF/eZgnM6dyOEXMNGMKDLFUkpV3Guhg=;
	b=8LWyFbOLyY4pXK2ZpPdvvRhPmEb0FuoeYZM1cRGzr6BEgR+ylMMIXIkJsfDI4HnOaPcmma
	vaQvCJuKOpgCRBqYrqfKeeBPUCksj4mDmVyW5zIsJCx5X7CCqyokkvKsDhz/OiSgrJlKGW
	UrZU8SnQYk2aEH4KqyeXZbaSoFo8bqg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=jKGzC7kW;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.178 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4e2fcc300so80927817b3.2
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 21:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795931494; x=1796536294; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+EHkK2WWoQQriF/eZgnM6dyOEXMNGMKDLFUkpV3Guhg=;
        b=jKGzC7kWzyfkG3dWkemrp4Agba1Zezwyp5FE6kvRucS5tgFYgklEW5SigTnneSoctv
         C4esKMXT+n1oXQwj2PvSkapJxEUG2gNhBLVugCInnaJL4ZIEH6QBclrMJdbIbN2DOeb5
         AU0qdDwnA8+3LzrG1C5pIrIzeRoyf3cwPKH4E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795931494; x=1796536294;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+EHkK2WWoQQriF/eZgnM6dyOEXMNGMKDLFUkpV3Guhg=;
        b=S1vRDII5bbsDOT11l4LCoIHdUo7v+EXHLb8su1r5+NVkCA3wzYCTXT/yXiB6HcgiBe
         g4vcAGQCcw6SsHjcq+Eo3RiZnXPP4X9NhJkJT6uh62urBopZXA2fPU2Obt73yEmZV5ul
         +R+I7GOS2AHQgou/9yZLeD6c3wtMKoRTwumXEhCNcbNAPIPnBSrs+xgy/wzKseYmjkxR
         Ld6uH7q2zsnT/nTZRAZageoCXN6yjqNXhUSlTVCB/t93V+ouCC8c3BiYwhs1cL3Yrxj/
         jKBT6ex7hYt2ALa3pKJ1JF1nsIXtQeZDyb8KqoWtQHQxi5fCDKyKgFs9sKIda24GCimx
         rj9Q==
X-Forwarded-Encrypted: i=1; AL+hErG53eWxOL4iHitm9zeha5gkNNN681XLQNOBANTBIsBZWNAPD6YtQj2GPk+iLvNDdkWOxpClkvU+Kg==@kvack.org
X-Gm-Message-State: APuU4Z9UfFry0RV8gq/DeDXYSQLufv94DlKEW4s3hfC5eg40YHJ+aITP
	YW5qz2+Cs2TJp9hFLZthjCF9+SMBWKjAwJZcQtodiy5QL0wAl3/IYW6JhFzebDGtg2U=
X-Gm-Gg: AZFdTZdGFnH1nio72wmTYgzjXCjC0uKOx4yZaekUgCGd0EIl45ZQqbFFxvLL0wnJOes
	fkks/MXnHZ251nrHhxmH+R8UpKLSh58dsLeF0pkPxC7TfcJ5oWnB9Zs7m+ZWPstMn4VBDXv55/O
	/tr5APAdjbUTEMNpWaLvcWUi2qL0XGuTdfWt3zaVaEXZpFp8qcRwSAAnEBjcEU2CGd/umkMLjgi
	uTDavG0kfskqtULttD73+pBqeugOu5fvhrct9qnFhjGnfcnFISq76Ks761YttXR//KAVzIyLEyl
	uyEdufZBNaFUIEivFq7iUuvdzuLsLVHWxInlwTN6gnE2O3zZNEnRO9YalRIXPFEe7eRP0DVY0n0
	CI0x4Ei+rlDcXOC7XtTu5rux5r6qVtTU78pSkE4rSLoH9kbNboeVvIlCIZK9FhDNLHdkYKv2WQm
	E/nECfyap8NRniDEEwQjNd0Y5PWuHPZChY+BHD288+dJ3MKLKcAWSIuWYUgtkH464wJrj3GgQjD
	FyhS1F4CVzuiUz1rzOeHWoVcpa/71EcJaVMIhN43K6e7KieH4sAJgLUW4+w6Ll/etSnblMfpkxd
	fKqIMUyz/cp23ouU8Y9nOSoY6O5hfffM/jq+hj/BCn/0F81GAxNwHI57FKmHDUGgPXZdN3K2To0
	z3eGJcBwsW4HdtcZ4XLan3ZodDXPgAIRwxqqC1HlrzBNfgsjzDCZO+LeHinGr1mBED5gNwtO9lx
	yhQp/uIzUchNz/BAekTOGSOTAcCR4bcyeF1p2NBBBU6BioUGpFZJ+N1FpYqRnVk5APrDwDsWuJS
	eTc48vfUrKVWDTjbtti3NQ=
X-Received: by 2002:a05:690c:3685:b0:8b0:ee4a:326c with SMTP id 00721157ae682-8b520533a1fmr105325437b3.111.1795931494318;
        Sat, 28 Nov 2026 21:51:34 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df335b3aesm13422269d50.12.2026.11.28.21.51.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:51:32 -0800 (PST)
Date: Sat, 28 Nov 2026 21:51:29 -0800
Message-ID: <cover.1795891579.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] mm/util: use FOLL_ANON in get_cmdline() like
	/proc/pid/cmdline
To: Andrew Morton <akpm@linux-foundation.org>,
    David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Chris Mason <mason@kernel.org>,
    Paul Moore <paul@paul-moore.com>,
    Kees Cook <kees@kernel.org>,
    Willy Tarreau <w@1wt.eu>,
    audit@vger.kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Queue-Id: 27862C0003
X-Stat-Signature: sfpbdf1w1uu6b5aimduc46zw1fhhnjeu
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795931494-205373
X-HE-Meta: U2FsdGVkX18MSudO0W/OCsWlNrYwUwWppT8/QXYCcRbzHb75+W8Td1m5NyBjBLhlN6UAGNE2HUEfOJqWwToOKPIvCGNdi6NI2vLdVVRK1ctaKXHKpsNROq4M1BmIRCSLup9SqUrmIZZand940eVTEmpezdKwYpdhw0Q/8QOOQrcxXhgFvq8fGFpsFex+JO2fdLH/ucmpG5K/PmeoUKyiVNBqeBLcMIYKB/A6LCzTQtLSGjVid9RHwg+6+R777x3lzLr25XRiiR4k9cVE/7DOSh81xcOkX+ZpMO3xU6TVWQ6/gVj7BQS5uLdyHBawYLK5Fo256BjozliY8OQ54V11CwfQgP0ib5Vb8IvZMjfnpQHGJIPShtwNaK9M3SviTBCQ53vxWuKkUZnINE9lGAREFwxThonAbfL9DXaV/f4sPaIh5h0gq1SePTjWgJvWXlIRmTti82Y0gqXncdBlaMIzd7qiupnjv7izUh1qY/Tr7u1Ty/xlhhgT8JkGf2kumZEp8FUjf/GwaYnXoBSFRiEAaazwO8P2F01YpF3AYFaK5N8EmWeyjk/8KrBtPzLsWyCH/ZOffIIKmHGKQj0eHYBHB1KsPCbfHrc3EYtX+bAJYx9la2p7bQGytAi3qIBQGstxWS2bdPb2VGOjjqoppcJsybpAT4qavs3cYURgkk4bXuRpPi2eDVmptODzKuzeKA8ql2l+Lir2OkJzC01ovnH+l9IfpJXH8YtmURb6vbzTvc5hzasPEFB+FoVjisZ/iatVTFFnN/iPivpU/3izTFLq8PAdf4zyKjeDne5zkb6vq5G4NrcsFv0SmdsJFwJ6jTUrS8Jb1ilxkoQ+yfdtYvf9htcevB3E/cremrFKJCFCxM5KDSvYOrKePF2trTmVN+j4KkTVU+C7FqrSsmkjjvxqgtJzgb0V73AqXEg/oWYTFX8fKMw2LIOW6fFJmOBwhUs+JxH6GyRBsr7ZS0xB/J7
 GEzz/Pqw
 i+2pZdVYCjGDEjLWWGBS6v/BP0VlRaQsnALegc0zmQDri+B5Zc6B2diaxY4/sCmDCWoghfVzD1OUJKxoMHUqXXNsNaCe1u/7pHXVjDFxTaMw9YQKICR8Vms9PbuOFN+GZ2+Nx/+R0vEOVe0dP8bJZi3bkW+uSgAYC6Y96+zjaXee0G0XCaiQ3EI5fatiLMI1hOCboASTKSoOK83P2kc1L91urdd2j0Jlia4lYPtftjzhRjNwXamzW7sQvn4D8nkcFE0ZCfrQ7HZo7p7M5d7VS741MOSadGuUB4cCRtlKlTFhqGvlV52qPkdVXtRqXnIO9ZC44qakuYN2qzpcWPHZRJ7nqVgX/7c2PtWJEfhyNYDI3hMEVQ9BdptAbyitOihra4gqn67fS1YW1TDV4o7fBns2pAse5maqWMED1jFagVpEQCGFhida525ga5pOrxfrFt/S+erp7tuD27ZstSF/ZZKZWCJIhW3B8ldZoChJ+z6eSh11hs0NOOj91/S9Myp6Fdot1JTYFmKTYCyC71IMSUlNnSjeR/3PKkHsXViPltWEQMkzpXepBp8hE8KKugTFGVAhKLWvCFeNl1URn8BZboXwiFM7R5ebF/jWVtRPQy/BhZZwYttbiwWBM4GH2X34W3XJIzI1sGKKWE2jx92Sc9TO924jdZtTxdfV58I2wMEOV1Lc2opBdx6oo7HVPFqaRyEKXZ56LRxcUjepcx8c0H9sj9w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

get_cmdline() reads a task's arguments for audit's proctitle record,
Yama's ptrace reports, loadpin and the msm and etnaviv GPU hang
messages. Unlike /proc/pid/cmdline, which has only read anonymous
memory since 7f7ccc2ccc2e ("proc: do not access cmdline nor environ
from file-backed areas"), it still reads whatever the task has mapped
at arg_start. That includes a file on a FUSE filesystem whose server
can take as long as it likes to answer, and some of those readers are
other tasks, or msm's hang recovery with gpu->lock held.

Patch 1 passes FOLL_ANON, so get_cmdline() reads the same memory as
/proc. This is the one for stable.

Patch 2 drops FOLL_FORCE, which get_cmdline() only has because it was
missed when 272ddc8b3735 ("proc: don't use FOLL_FORCE for reading
cmdline and environment") dropped it from /proc.

For device mappings, patch 1 relies on "mm: do not call vm_ops->access
with FOLL_ANON" from David's vm_ops->access series [1], but it doesn't
need it to apply or build.

[1] https://lore.kernel.org/r/20261122-access_shite-v2-1-808d8d2aa700@kernel.org

Chris Down (2):
  mm/util: don't let get_cmdline() stall on file-backed arguments
  mm/util: drop FOLL_FORCE from get_cmdline()

 mm/util.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)


base-commit: c6f53520f32302ea64cbcfd7cc25a31081e34548
-- 
2.56.1


