Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10D78606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 13:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktwnmSEQ
Received: by kanga.kvack.org (Postfix)
	id 193C96B05B3; Wed, 30 Dec 2026 08:41:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 16B276B05B8; Wed, 30 Dec 2026 08:41:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0A8C76B05BC; Wed, 30 Dec 2026 08:41:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D5D816B05B3
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:41:49 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 42AF9120BEE
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:41:49 +0000 (UTC)
X-FDA: 85600762338.26.F8FE230
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 4AD7680008
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:41:47 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ktwnmSEQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of guoren@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=guoren@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798638107;
	b=vei1CyAGZHpdrLmDsoF66B8wFiD8puIZXj3x2qWgr95ZR9Ts59g8olofNRqkzMpBGsX/UD
	boAaXhINas3s5w2VW/WkN8fop68uxy3hRr4FEpOC4wki5+OIBmpIg3j0v2TjYXY4Da9OKn
	HjEeKjfo+qzdLxbSpNVouI6UV63FRMI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798638107;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wrg1gtIjDOHboa7ngArd3YcgSKL1flgL1gVZZ9Cx/go=;
	b=58bzyPhhtIPbfOU9LtPgVGVT27c9vFHHKBp1eps+OA9SFRBhSUuRJ9IliRZl37yKgFXYTn
	hrXbdaPEmUyE2+XNi2cvUQvtyfOT8ejRL8Ti4p3EA95SkVwVd7iFJP56deBu5Kj5i6ECHe
	2uAhb4bLBm1j4oM4npDV7SBIVjGJMVc=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ktwnmSEQ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of guoren@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=guoren@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7AE9344712
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:41:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 615461F000E7
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 13:41:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798638106;
	bh=wrg1gtIjDOHboa7ngArd3YcgSKL1flgL1gVZZ9Cx/go=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ktwnmSEQomzzD2zo8s9hhB2t1BLRZU+pzxFZZNPLh9qVzOd1dcWJD/ol7ZrjIHKLT
	 d6Zh3jaw/n64nCctA4SqLL5MNwNx16p72/uUOXoiUzdiNrtPg/kWLJpZwmfB0pgMPV
	 fGgHMBCrhWSxGCGjsFNQTp/D1HDkzSRet/pn4J3eDb2kq0Lf7HxceU04NqQY7VM1gG
	 yPFzj5L36tbGxDmUwfeBsACx8Kj+Wvi4oGgIE7TE1J1BEIvEuWhFLp9VVN/4rrA6df
	 hC98zJgQVNDDGPLfQhXpQtFGapCQjcXh9hxinaLtXeRonvJhIDGEqlXbZyJfZ6Anxm
	 hxcx4IafhsYEQ==
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f15e363f36so3425901f8f.2
        for <linux-mm@kvack.org>; Wed, 30 Dec 2026 05:41:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHd56zo1goXEgJRQIAtmcZhmDj4kW3XlLXCUrhZsQoNfnVBt7Idrof1vwJZQC5tULM/eZhhMVAtLw==@kvack.org
X-Gm-Message-State: AB4q+uFJxrl01lFiULJjTZ4/BXo5Vhki4BqM4OMT+CTFcUA0l3otAOqc
	jKjI7LnPTYCXd5tmMFZCyZs0NCediAImVB9h98eTYD2vEIBef2wYqnVS8kgzcQFEIy7dnd+ZSeR
	KmjficaDcmXv660ePN6ftODtQ9+K6SPY=
X-Received: by 2002:a05:6000:290a:b0:4f1:3f54:2c5 with SMTP id
 ffacd0b85a97d-4f13f54033emr35439368f8f.42.1798638104728; Wed, 30 Dec 2026
 05:41:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <01765099-C8BB-4191-BA1B-4616D2A95410@linux.dev> <20261230133416.75923-1-fangyu.yu@linux.alibaba.com>
In-Reply-To: <20261230133416.75923-1-fangyu.yu@linux.alibaba.com>
From: Guo Ren <guoren@kernel.org>
Date: Wed, 30 Dec 2026 21:41:31 +0800
X-Gmail-Original-Message-ID: <CAJF2gTS_1OzXXFGmQfWipPvFjnt_X2zr9VaqdDuwZpziVpOq5w@mail.gmail.com>
X-Gm-Features: Aa3M54qZTSpM1PS5qbK4ydas9y8VkZEfWta2T4gM9f6mWm4gvgaRXQcSSgBxOCM
Message-ID: <CAJF2gTS_1OzXXFGmQfWipPvFjnt_X2zr9VaqdDuwZpziVpOq5w@mail.gmail.com>
Subject: Re: [RFC PATCH 1/3] riscv: mm: Add an option for global non-leaf
 kernel PTEs
To: "Fangyu Yu (XuanTie)" <fangyu.yu@linux.alibaba.com>
Cc: muchun.song@linux.dev, akpm@linux-foundation.org, alex@ghiti.fr, 
	anup@brainfault.org, aou@eecs.berkeley.edu, cuiyunhui@bytedance.com, 
	david@kernel.org, jszhang@kernel.org, kvm-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-riscv@lists.infradead.org, palmer@dabbelt.com, pjw@kernel.org, 
	rppt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: uyn75c8bsqncwusaxhwd3rxd6quxmiqi
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 4AD7680008
X-HE-Tag: 1798638107-236190
X-HE-Meta: U2FsdGVkX19PuCNjjjp3CcIdtAWaKvHKAhgvO5CrCAeS/m7tzdpzqWEIbpQzYdEyEtCe8UgpJyNK3Du43FShPtFu30rPYJ4QYhoFmt/qUCaejqWGtDegPRz7K5JUyCPl59tWQA2NR2mDqxcBicXCHGK6QCBtUqUYzlQ0haQ0Rin1NzrfKAPNvqI2fEVAdejkpm+ipEgL4IauOIwqg2gWJWsfPR+y+ppivdDrZmFSjvL10+zbaVzPpbP7MijZfBC0IdXHX0HWzh+V6FjKATPoCiq0TqfTLosSshwzc266vaDGM1YgJ7ouoodcd6tJd4LvTIKIatHv45JjhgBip3SvFVtEmHAHCaGsYiLZRiiMHC/mGxVWf4a8gPHp8eZVkZoO+1XA1NKSMIhbLhv7euZ2ys5AThb3l1Wh9IAowNq2/zsZwDCOmR5daUd6skTKskACPYfNJvXbApundDBdwBAy7XdzWdZHbV10hilz5Dw7vpHV0f/QTTx35WZzWvqaWA4zgsxmYoyp2pUMa+ZeLW8gkEpe4L/ywzDkgM558aKAJhIWuRv8KaeMMmCtmNrVkHvk8HSq/sYYFeG+iSwCNZI9mr1F3mrRJhwbJawTa3YuTmKMkJ4LAqcaVYV911oG6sT1oJzv4zfD/OuLd8oErLsvSqSgicxGSG3m5iIJEtoLQDwz8EaZRTb1v74EXwAlLfUOC/m2zI+X2kfXY4C8z2/0uhvcLTIEU2+3jmBx4eX0jgzfTjuInrZ4l9K/k27iVnpme1bLQgTdhQ31teKEuuVIQpxu8os3UA/ejEWXmSswWgHmxu7z16ai832c+qfrLd0FTIQoxbncmTMnAnXjiH1CZ0diLnuHZtjyayn7+d7Smzmc2KDZL3hiWDPJOyjKOO6eVtkGsg11//nofvUqFg56CbGQnw8sp+Ke9Z9RuMsLbxnCM6+hGqh3iyEaYjfPsmLyK2XcS/NTID6DMMJbZvg
 svnsfIZD
 6JlNkkp6OO9pviqDXWUuLndP9ydTSqT8UnTZ7W+slJn9DItKFHDga8NBwF9DzlCVh1QCR51MhlRi3WFqmbUP3p/qnnowNwoQtG7Kbs/V3AT4mdn4dAYQmDuGx0t2lKREhrht4ixHNhiZMcijM56J/PAvcP6ewS/I7g8w3rYjajBqsF88S56DAOulCqMQPLdxaN8EQee3eZdWXIWujS0eBFTGk7nNqqLHJa+UtPokRRSWjOe2nbGUFX0ecejqsk7esZuRK18bSDcqOYgVugiTmecdav6J/uhzN4oA9Gw0aBwstJ0HZEQvJzE5+QfMiocv9mGhzQXiyQkQ23/wHuP/9VRBx7fnWwHwQRtzVPs7CzyiSmMYWT1ArWpxTequb1+FseuDzgreGN8J04xBG4OR8IWB2KHD8KcqaQpfrr9V0OqGolDuENJ+4jdlp6AB8TnLy76g74SZ/s66RV2ooIILREplal7AsCRCa60XtTYe62K5o064xTSHIdj/CzSjfUY19O8Pc2E9qrSZ7NdGxULiCWLgADgSUBHqMMYX34N/97AEz2wWjoNLb9lf1Q1wtUGk5vDrQpSKXI4hKjlVVTkztwMCndCSGlSbUWbB7IH/rnO/guesxXiPOjM2tXw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 9:34=E2=80=AFPM Fangyu Yu (XuanTie)
<fangyu.yu@linux.alibaba.com> wrote:
>
> Thanks for your feedback.
>
> >Do you have any performance data to support this? As a distribution
> >vendor, it's hard to decide whether to enable a build-time config
> >tied to specific hardware behavior, since it breaks the generic nature
> >of a distro kernel.
> >
>
> I don't have performance data from real hardware yet. I hope to get
> access to suitable hardware in the future to evaluate the potential
> performance gains from this optimization.
>
> >If the worst case on unsupported hardware is simply no benefit (no
> >regression or functional issues), why not just enable it by default?
> >Otherwise, if it can hurt certain implementations, handling it dynamical=
ly
> >at runtime (e.g., via an extension or errata) would be much better
> >than adding a default-off Kconfig.
> >
>
> Regarding the Kconfig option, the RISC-V Privileged Architecture,
> Section 11.1.3.1, Addressing and Memory Protection [1], states that:
>
>   "For non-leaf PTEs, the global setting implies that all mappings
>   in the subsequent levels of the page table are global. Note that
>   failing to mark a global mapping as global merely reduces performance"
>
> Setting the G bit in a non-leaf PTE is already defined by the
> architecture and does not require an additional ISA extension.
Agreed. I don't see a need for a separate Kconfig option here. We
should set the G bit in non-leaf PTEs unconditionally for shared
kernel mappings. If any hardware issues arise, we can handle them
through the existing errata framework.

>
> For implementations that do not take advantage of the G bit in
> non-leaf PTEs to reuse cached page table entries across ASIDs, I
> would expect this change to have no functional impact or performance
> penalty.
>
> Given that, I'm inclined to drop CONFIG_RISCV_NONLEAF_G and enable
> this optimization unconditionally for the selected shared kernel
> mappings on RV64 with an MMU.
>
> I'd also like to hear what others think about this approach.
>
> [1] https://docs.riscv.org/reference/isa/v20260120/priv/supervisor.html#t=
ranslation
>
> Thanks,
> Fangyu
>
> >Thanks,
> >Muchun

--=20
Best Regards
 GUO Ren

