Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 072D4606A31C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NvOlGu7S
Received: by kanga.kvack.org (Postfix)
	id 140546B05B3; Mon,  7 Dec 2026 15:08:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0F15C6B05B8; Mon,  7 Dec 2026 15:08:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F23326B05BA; Mon,  7 Dec 2026 15:08:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BE2256B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:08:31 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1C5A1A0A7E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:08:31 +0000 (UTC)
X-FDA: 85518274422.21.BE041A5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id 8B23E180015
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:08:29 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NvOlGu7S;
	spf=pass (imf16.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796674109;
	b=ejPNXjzpC6DeDu62Ylm8hDAZUV7EDHWepvf73bOsLef32Otg2Hk46COoNBxlN3fSjLraSe
	88fXsjSlfWm3TunvtsXY/KlZnsyTOLHdUEkqdm8rHLDwE24Fn8B1WEwjeQYJrquKGdQp9e
	rTQuWLGD2lMmLwkHCs1ZVNHMm4hCuRY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796674109;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/npX+nZuBisSINCZCJF1tCQaKIqOhrqcvqFAC1UjZrE=;
	b=0MjRBvKeTOg6/Ejqwg3OxreU2hjG++OnR1lPCWoWvkJdaptKISE2InL+V/kurIfNyoBgRo
	TKLQFqkBNpbuPF+f6N7bkcJ0UqJoPhCNDtcTQmuCn4yXjEhtrn+xEGrCSJKRD4LFJbOS0u
	Wh/JVMAfBKg1DwXz6CPYnD0pNvOy3kA=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NvOlGu7S;
	spf=pass (imf16.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 09B4262445;
	Mon,  7 Dec 2026 20:08:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 573611F00936;
	Mon,  7 Dec 2026 20:08:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674108;
	bh=/npX+nZuBisSINCZCJF1tCQaKIqOhrqcvqFAC1UjZrE=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=NvOlGu7SXT8cbV0erC9Dbe7faT5Y4kU5jUrCz9mWbum3nnF86jZJ/a+sA6A4cZtDo
	 DWUNqAXszNKa1saOyY5oHUZcHcaCI8YLsBm2ik0rqTR9tNPb9ye26jFI6z1F7oDaIZ
	 y/+JgK6yWWNUfrJQXjzIWwYKttqMzXWHAogAbWKYhFD4l4Vs47z62Q8hOV/92ltz2f
	 VMxuLPGx7IcihJAbT50jmvsBofLQn/YTxlaRGABN+QmUC5KBeCXjPRcQ6/ShilAm79
	 Qnaw6sebLXVJkVynO+DDdd42YaarP07bEyfaXqGhPEYNpbDewW3jhAo6afk0eWFZfI
	 mkRB9wyMHsewQ==
Content-Type: multipart/mixed; boundary="===============9027505205349711859=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <e44a618b431b9111f782d38b746e49fd26dff5763aac818974fc7047c61fa548@mail.kernel.org>
In-Reply-To: <20261207192655.247988-1-vineet.gupta@linux.dev>
References: <20261207192655.247988-1-vineet.gupta@linux.dev>
Subject: Re: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu variable declarations
From: bot+bpf-ci@kernel.org
To: vineet.gupta@linux.dev,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,bpf@vger.kernel.org
Cc: dennis@kernel.org,tj@kernel.org,cl@gentwo.org,linux-mm@kvack.org,akpm@linux-foundation.org,chris@chrisdown.name,acme@kernel.org,yonghong.song@linux.dev,eddyz87@gmail.com,martin.lau@linux.dev,nathan@kernel.org,nsc@kernel.org,linux-kbuild@vger.kernel.org,ndesaulniers@google.com,morbo@google.com,justinstitt@google.com,llvm@lists.linux.dev,linux-kernel@vger.kernel.org,vineet.gupta@linux.dev,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 20:08:26 +0000 (UTC)
X-Stat-Signature: mrcpqze5b79uozdm4719ji5j85dbgrmd
X-Rspam-User:
X-Rspamd-Queue-Id: 8B23E180015
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796674109-432609
X-HE-Meta: U2FsdGVkX1+ZeY+tMtFxBLDbe2lembiQDMTKA6ypJi14OhfRNfZLmztZI5+MO0ZcnasSUVNdxuGf9O5t4N2fKpmm0kgULBDt0mU0MQUSBYDPg5hQC274d3gIQzvDV25UmVCisIdoQAz79MkbmQvPAEY9r5cooKUNfFUb6tYb7MY5YWPQIk/5MGUzk+Ua5iM8IzK9tefibPVCsitd1sAebLpsG1WLFbpTbr+1LrLDEfpyg8+TxreK0E6rML40woChbjvQzljuqPnDjHeVl9IpyI8mOGA8tvdEvHyVK9UFH+QHdz2uBQXaHWsXQQ6De2qziFo4NRQrqXX1j9T+adOB2H2qQcXtgNqsWG7DW0CXSqGr7CuJU3jqKOM0r2ZQEAB2jxuQGre1TYuQsYIxEZIFckS/WbEME4bBqokNhDODGvQvuf2/gT8HgV8KZFGVdTR2Xn/o/h9fmlsPIhoaYPaA81YpeNqA6FqhLDxwP6oRzx6hgUeDJeL1C58B2U9Gmf6tWcivthSEIzFUiurxR+F8VkkoHqEMrwac7H851Ixy/nVTXGM7dcDzZMw8uxx7qj6Tqyqd2EWH+F3f6B4LwU6M5QLayDoiaMJgl5AQqPI3QqQiowkURdjbraECMfUW3hewHiQ+PQhAzowxPqE+Tvwsll4hjOg5o60hkr22tWNxAE9mBSq6Bm3yzbA55tN1GLbY4c1k1h6yq0t0QdAPwVB51u22P456W7w+07SEcZ5zf5VxrX2xh+2nXI3jYCu8/4BURl867BpK0sfbPwd5ueeIPvRO8Ir+YixLLOK8JlREJfSWKWpOKWYe4xSovO526SmEAFQCeSlVOZVBCDS3HacFM64anj7eADYvoARk1/S1O8+AQ8aExdH68q5vfFnsj0n4SZeTW9W3w9ATmotwPqsS8cvH8KNCe+EsMO7umiRVnEQ1MlrXkEBXEUHz8xRfxrYR0/tt+Gqmo/Tz0E1o2LB
 8AhM0obG
 84rON5aAISOVxnv0bFwn3AGVlzq7CaBrhwleuzMDP+NYCJBeWPm10g9naXSaYI4omZITYN2/YnVhah9rMVZsPKh2iBO8FX246WdvzXG1HCuOHNy+rGe/h53Yqu3wdJQADiKhutCaHK718L+7r0G4YYhF65VpfcjhgkWWPoM1k73aegQeTgSvXVnVgBtQ+RVNYtVWUkIPoJQG9f7JPpKTgjLR+41+AGl2HLNvh+3d3oOApfEcDZhq2u2mnhjLsKvV41LExdTSaAIeF/Y1CcO/gLDh2+nxovO/ERJqAIJ+Rii993X2Wj1r95nq24SThpMgOCbNbOvJpxSF9tUD8acFgfw24Cqv+SP28TNq6nmRx4zQMGvmjSoKEQPYf3ZCXmcsWVybWXwh/huqYg3d6LtLcu640/2ei3FWTYWSVKklGij9tV4Ryd1xb/aZbuXDfSLFT/epzkIVg1YtoZvYKBCL0/T1ou8z4eFPJO21V2S0Y+JzOd0jaZSUMuLXHQQFS0UrD7PZlK7BGzzUGtAtiwIBPUQvGxFObqDCjYbTbIxGCrBI16znZFhEUg+fTA34CNxdNPQswcjwABQE+2yXfgzMz/OU/C30wFIxy3Ul8oLgh9o4bfNikPeGlpXB99BNOAuHYX6Jxbgakq9NdiScHgx/kHLYppFPFaH3Ced+wEyRV1WVn5GbDxuuhWt6EG6VoeKHGO7vYSgJoQXsVDXy9GoeJKE2IJsb+uXLweHOIEcXTnNLZauHX+PVVoY37bRAaYRg34WLjU7YyN1AO76w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9027505205349711859==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> percpu: do not put btf_type_tag on per-cpu variable declarations

TL;DR: Commit message only: it reads as a fix for a current GCC -Werror build
failure, but in this tree BTF type tags are clang-only, so the failure and the
defconfig numbers don't apply. The code looks correct.

>     percpu: do not put btf_type_tag on per-cpu variable declarations
>
>     __percpu carries BTF_TYPE_TAG(percpu), which records that a pointer
>     points to per-cpu memory. __PCPU_ATTRS() applies __percpu to the per-cpu
>     variable itself, so DECLARE_PER_CPU() and DEFINE_PER_CPU() put the tag
>     in declaration specifier position on the variable's own type.
>     arch/x86/include/asm/processor.h has
>             DECLARE_PER_CPU_READ_MOSTLY(struct cpuinfo_x86, cpu_info);
>     which an x86 defconfig preprocesses to
>             extern __seg_gs __attribute__((btf_type_tag("percpu")))
>             __attribute__((section(".data..percpu" "..read_mostly")))
>             __typeof__(struct cpuinfo_x86) cpu_info;
>     and GCC warns:
>             processor.h:232:36: warning: ignoring attributes applied to
>             'struct cpuinfo_x86' after definition [-Wattributes]
>     which -Werror turns into a build failure.
[ ... ]
>     A side effect is that an x86 defconfig built with clang (not GCC) loses
>     140 TYPE_TAG records and the 140 pointers to them, and .BTF shrinks by
>     3360 bytes.
[ ... ]

Is this description accurate for the current tree?

BTF_TYPE_TAG() is only non-empty when CONFIG_DEBUG_INFO_BTF and
CONFIG_PAHOLE_HAS_BTF_TAG are both set:

    #if defined(CONFIG_DEBUG_INFO_BTF) && defined(CONFIG_PAHOLE_HAS_BTF_TAG) && \
        __has_attribute(btf_type_tag) && !defined(__BINDGEN__)
    # define BTF_TYPE_TAG(value) __attribute__((btf_type_tag(#value)))

and lib/Kconfig.debug restricts PAHOLE_HAS_BTF_TAG to clang:

    config PAHOLE_HAS_BTF_TAG
            def_bool PAHOLE_VERSION >= 123
            depends on CC_IS_CLANG

Also, x86_64_defconfig does not enable CONFIG_DEBUG_INFO_BTF.  With GCC,
BTF_TYPE_TAG(percpu) therefore expands to nothing, and no btf_type_tag
attribute reaches the cpu_info declaration.  The preprocessed output and the
-Wattributes/-Werror failure quoted above would need a tree that allows
PAHOLE_HAS_BTF_TAG with GCC.  The RFC cover letter
(<20261110012235.1024461-1-vineet.gupta@linux.dev>) said as much: "Currently
PAHOLE_HAS_BTF_TAG is gated on CC_IS_CLANG and the goal is to allow
CC_IS_GCC."  That context is missing from this changelog.

The "x86 defconfig built with clang (not GCC) loses 140 TYPE_TAG records"
sentence has the same problem, since a plain x86 defconfig has no .BTF.  The
measurement presumably used defconfig plus CONFIG_DEBUG_INFO_BTF.

The code change itself looks correct, and in this tree it only affects clang
builds with DEBUG_INFO_BTF and PAHOLE_HAS_BTF_TAG.  As written, the changelog
reads as a fix for a current GCC build failure.  Could it name the needed
configuration (GCC with btf_type_tag support, PAHOLE_HAS_BTF_TAG allowed for
GCC, DEBUG_INFO_BTF enabled) and describe the patch as groundwork for GCC BTF
tag support?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47903617434
--===============9027505205349711859==--

