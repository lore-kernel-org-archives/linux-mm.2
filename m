Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 01A98606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 26 Dec 2026 01:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=iKZmLt9b
Received: by kanga.kvack.org (Postfix)
	id 14EB76B00EF; Fri, 25 Dec 2026 20:34:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 100CD6B05B0; Fri, 25 Dec 2026 20:34:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 015A76B05B2; Fri, 25 Dec 2026 20:34:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D09C56B00EF
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 20:34:43 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C86071601F1
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 01:34:41 +0000 (UTC)
X-FDA: 85584414762.30.B1CE147
Received: from out162-62-63-194.mail.qq.com (out162-62-63-194.mail.qq.com [162.62.63.194])
	by imf20.hostedemail.com (Postfix) with ESMTP id 5E1A91C000C
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 01:34:37 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=iKZmLt9b;
	dmarc=pass (policy=quarantine) header.from=qq.com;
	spf=pass (imf20.hostedemail.com: domain of 1045704958@qq.com designates 162.62.63.194 as permitted sender) smtp.mailfrom=1045704958@qq.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798248880;
	b=4b3eEzEkMnZdEkLnxC/OFG7uW8vxXpNQEiTmLB9xhC35hx4a72seQiB+zkzduVJ0/N4F8v
	K7YgAzTZ5Wba+txVpC0/eC+aa8Vb1Gr1LAaHeYIZBQ7o4HD1+OUBU06wPbX1ZHE4b8S3SV
	xGBjPufGnfDSU4dQZQGP4P+m+eD34yM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798248880;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VdqAFmkYptCrbUQ8IueEF1Mlst1cUUpqO/NllBDMa2A=;
	b=lAzC7Gqtm2FmyXwsQNubj2ny+UmLQs/D4TcyIB2lnQsAjZYPhXADsZFS3kmnJ+rHX10WFu
	sEcFfblvdsvxhnPVdEzTtsSXnlMnp15DE+Rm2uHn2F54OoOe8P249YNlZEctjfvs7qryXT
	YSRrF1rw+DsT7X+DyehNRyU3faIUk0I=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=qq.com header.s=s201512 header.b=iKZmLt9b;
	dmarc=pass (policy=quarantine) header.from=qq.com;
	spf=pass (imf20.hostedemail.com: domain of 1045704958@qq.com designates 162.62.63.194 as permitted sender) smtp.mailfrom=1045704958@qq.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798248873; bh=VdqAFmkYptCrbUQ8IueEF1Mlst1cUUpqO/NllBDMa2A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iKZmLt9bAceOzDHjy1uAAbJdg0tWiSJjd+s4D+iEcoVa40jwoIAhEAa7NVHCuJNm9
	 vQ1JMUtkgp0jGuNjkZd7rbqO9yBno5/Lkvsqgd17Rfb8tb4PBMILhU5NNuu4YeaqBI
	 DvCT+HEWCPTP8drFFy16pfbkttih+W5FS5OGm0vc=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 896B526C; Sat, 26 Dec 2026 09:34:22 +0800
X-QQ-mid: xmsmtpt1798248862tp7mkdvnc
Message-ID: <tencent_E1857CE0A7D1F65A624EABDDB175F32A7C09@qq.com>
X-QQ-XMAILINFO: OZMlMiGBv3y9P2KjeZZRgu/GlAPs7jyj0HG/h83PCE100UA7zV1pi7rvB3Or23
	 hLBtmso/PiRycQEKxYXBibigMm/OY5SE1CDAEEKhu6f5PwHGLpRDMZ2nm676Lb3mpRRRzyH9B6zA
	 0e7ixqxopcrEqwuUBiVPfN/MlA4XfgW1lOKpGpRJe8N4pGuimXmbJM1pEFMC43NWMiHc8z5kWnY7
	 YJxS7lUeU6HxSxbVZVv4n2+wVz1SVG0lo8YYda6P6bxeozn0FxUM7nH5Lc1XXFiglCCW2DbmWw8i
	 ez6djIDDnJotblt1OnyYMgok9RN+h66YQzUMbz9JNX+m91F0irZ0GPCdFhV2tv1s8SF403KV6/Up
	 ydTpO/tOki82llwOica6Rj1kr9aX0QFgwjPiTqrUQo7ZA9G99iTbfJ+Klbh9v9Bf1kgGg1iVuNc8
	 oQXs166F1bEk0moei0rL09mWfR6YpPyBdHyZCfMOMAf2jR1uAqbr+7HKmo+mvyftrbeHLCGAdysS
	 kHoBtJb5LspnXjPURcUwwqIM+Tgd1kAI82hbhbATH568wXXB3Ga/T+lu8ZaPfdUIvUg7GWllPSqp
	 Mp0rbQbvSGEGfy+YewNQypfu+Q1CuwqD0DdtqIBxR6xC/d3NGO++bfVbpiAsFq5+HAnlvLAqfMds
	 VXx+NFe+N3pvD7N7bAlDelP7sKO5Tnz89+4B1mI7gIwwzqQ+7kyQVF3NJn7TdIgHBKr0h29o1WWf
	 lIEGnoa0XmT+1qZI3CnpomQA+jI0vS9NDbYRT0Rn2pIgkvMjUm7I/whOWomWVAimJvOU11nW+t8B
	 NKttoqsEMfyeALDWqoS1uutM62WN94lpxw9iyykT/HXVNT65mCjKx5OukjXa9afJ4kxS+dvup/KB
	 aDJe8B2gVhYmApESrwRnMplPv/9EMngqrriHL+u2wEvTXPJYh0eiMMVYcZx7ir/U/iTL3dU+vOu0
	 v2Erfn0aBu5mdLTTypou7EFmYdSgfO1E/C3SN7A2l2CQpAh+ASBpf57hO8E/i0GCjiCAOS40ZwF5
	 E09mqUluBT6pUY4FaEs0uXasjcFySk4ZCGyhZpeiJhnR4gUugCEuUi5T9GKmxED2yQE19pwPl7/x
	 O6teED
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-USESPAMBG: true
From: Jingyi Sun <1045704958@qq.com>
To: Brian Mak <brian@bmak.me>
Cc: Pavee Zheng <pavee.zheng@gmail.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	David Hildenbrand <david@kernel.org>,
	linux-riscv@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: Re: [PATCH RESEND] riscv: mm: make pud_leaf() only care about the leaf bits
Date: Sat, 26 Dec 2026 09:34:16 +0800
X-OQ-MSGID: <20261226013416.31068-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ay10-UVMJblwp4hf@bmak.me>
References: <ay10-UVMJblwp4hf@bmak.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: eyhobjpwtmtmusbg761pn43kgxtssu3e
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5E1A91C000C
X-HE-Tag: 1798248877-617104
X-HE-Meta: U2FsdGVkX18LxgAZwBOIci77rzPrj4/N55pTOspkFvDQXxWdgyiPmk3wbu7/92MijvPGO2VE4my7WG6h8ZNAKGYCIOmUcQbXMjNkLIctByWfLm2w0s18OhuB7Yc5JYN1OTvF3yxKTtQPG/OZTJdJJjv+OKxr04n9q71mzhCBm9aw7fhc8SP4qGZJbhD5fVOS9ejMapk52svrIvmXqtR6xoMQBfNSQyAZyKBgK9XEYShhpVdqRW8Yzq9C+/jxqi2SoB2vTxctf7qDKOBm2DMztkyHwHcAYtIZObdUVpkie+ayCdAZqdNdQV4AdGL+5nERwHqxvngA4CNQq4pU0e9xHuRTaTdcQJe0yTmh/eIgRY0HL5SVLx+5x7wohVEWD5y4Axam3DD4VGHGBM6Y59geqAHh6HgomlTADk+ubLMcrgmWCAb22LUPdC5jxT1xkekoSuXBrv0PXV/LPPBV1c8ePacmoRqZ4Za8tB9KCmtZXkfqzofreOuhEw8pHbC+yBezl7JhnH0JCSpBiZSivTbS76eTkkLhBFBqP3MpI/+nEPUacvSFA3M5NHtcuoyzME8n8qjLPy2xBJVxAAuSx6cYcbMmZpn9xwZpRrDQ0vq5+6COIs2Sk+FeOsPJbv95coflW5ggTyq9wuNcGnfirD9V+Tvw/yuc/8faup6Fi7Zj0uJPwq01lm0iNE0uYFquIHgzLwkoTxHOHMHGxoOFwSBdbVzgBc2uq2xXlLKeQ/220xrrCyXjUT9HfWfjbYcSoOlnvAtgDUKWaKwy+OX95ARL0NjdZMZEHrcZuIQpl7i9PAjbpTZKDElKsIkr1v+keYQmZcjemNbs2j/EvP0F5DSQP6tLs1uMW/tZJCT7o43DgJMdDQQbhNlqA6Ftgofc2QMAqZ6iJEiuh+Bo9z4SHvFxFbpka9Og9ybsiaiQ5d20FtnkKmiaSGAsv2Pp90mQtBAd2QQpsFF6WdbUPWF+mmX
 jcgf6JfU
 eNiR3B7i/nZ8qjoT4qNcohixClSokXjXSRbfWr3qyPC6LljBbY2nd/WrqzG7KXrngFLYk9+zFAOpXRljKKi0Ew0tHYg5ETpakDW7rBVYpY0/DRHGlgUHu7McIsVUD4Kci+6oR2bzubu1JMT5hSsY7+h77kg6+pYlCfE/lH3e/QEVSewDRXLRiNTaVsiOjGhAt4zXW20HNO47BgdrESLOMSyey86MmJpjODqJmWfVQZyoFDl78AgkXi0EDqRkKF3T4y0k5FhuE4jQq4g1z11xa1z7IwklFpe/jZJ7UaoFVXrezC7MS76w/4ypCdCU3luFIFRZ8hKG8b97ZGVWegs0FXspkRO8Voz8c5kc0Y5VhZG/WQhypXBaY/qUBXn7U3qVsoXQASOPX/OqxruyCg/I1xThWM6FtScPh6Rgemyzii0w3/UbQUCkgX0ThZGguuEaaFLCa7zH6J5HDbQa21nhMVUWL5S4s/hByZgb8HLg+X8SXYtwv8hED1kGhs4T17qHds/ewmB1PZJESLLQyJGT856FTv6TcZgBgeNRV/O4j+ouVYIat/PqOXIlWTrt72pSh2m4bbWxdYSMPKcHjQpQNNdRR6w1hNe9IWK81xbJbdg8ASY8UXxkkEKdyg2QmV0qeJqooRAHtnUR/d7Kg9HiXd7sZRw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brian, Pavee,

Thanks for pointing out Pavee's series!

I took a closer look at [1] and agree that Pavee's series addresses the
problem more broadly -- in addition to the change_huge_pud()/zap_pud_range()
PROT_NONE PUD failure we reproduced on a 1G VFIO BAR, it also covers the
1 GiB HugeTLB FOLL_FORCE livelock and wires pud_protnone() into GUP/HMM.

Looking closely at Patch 4/5 also reminded me of an edge case in my
standalone patch: on riscv with CONFIG_MEM_SOFT_DIRTY (SVRSW60T59B),
_PAGE_SWP_SOFT_DIRTY borrows _PAGE_EXEC (bit 3, which is inside
_PAGE_LEAF), so checking bare (pud_val(pud) & _PAGE_LEAF) without gating
on (_PAGE_PRESENT | _PAGE_PROT_NONE) would misclassify a soft-dirty
non-present PUD swap entry as a leaf.

At the same time, note that with Patch 4/5 making pud_present() return
true for _PAGE_PROT_NONE, mm/memory.c:follow_pfnmap_start() currently
checks pud_present() and pud_leaf() without rejecting pud_protnone() (as
also flagged by sashiko-bot on Patch 4/5). That path directly intersects
with VM_PFNMAP 1G BAR mappings revoked via mprotect(PROT_NONE).

Since fixing the full pud_present()/pud_protnone() contract cleanly is
better long-term, I am happy to hold/drop my standalone patch in favor of
Pavee's series once the follow_pfnmap_start() PROT_NONE check is addressed
(after the holiday freeze). I already have a QEMU riscv64 Sv57 + ivshmem
VFIO 1G BAR reproducer set up and would be glad to test v2 of Pavee's
series against it and provide a Tested-by.

[1] https://lore.kernel.org/all/20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com/

Best regards,
Jingyi Sun


