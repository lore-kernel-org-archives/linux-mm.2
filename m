Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BCDB606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 03:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=grVBS/mD
Received: by kanga.kvack.org (Postfix)
	id C927C6B00EF; Mon, 28 Dec 2026 22:18:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C43256B05B0; Mon, 28 Dec 2026 22:18:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B32DA6B05B2; Mon, 28 Dec 2026 22:18:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8498A6B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 22:18:03 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D38321607EC
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 03:18:02 +0000 (UTC)
X-FDA: 85595561604.01.F2B523B
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	by imf11.hostedemail.com (Postfix) with ESMTP id 037A140005
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 03:18:00 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="grVBS/mD";
	spf=pass (imf11.hostedemail.com: domain of pavee.zheng@gmail.com designates 74.125.227.133 as permitted sender) smtp.mailfrom=pavee.zheng@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798514281;
	b=QoxGk94mINDGwYpmQpaTUmUE2fr7LvQVqzeIb0rwCjQ7qOfbw8iD+53UGQh6xb0oI2+/nu
	7NOfSMolLrZokMQWhb+k4sgOP372j8Yq+OLCy55HVZKZ7gKQU4yYHLDuQkSE6ouzJ9mKfm
	Y+WdFAIndgcKN1r+2hhzTiOJtZsco7I=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798514281;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3Ryyt1QEPLSpX4dLkHRIxXYL6ByT+Ri0ZHJ+WCY7fxw=;
	b=BKYWErpOSD88ciWyu4YN6TRv7sg+9KlLqQm5T6axgl+x8Lwq/f/9NV1KDA8DBkH8CaAUyk
	lZkB99dz1P2quUhQo/7vt2yy34xWSlZdatig7bsZUCXJ72XUVgPZAelU4mXIwIXQnsSMRi
	ao/WZcp6l94qX/peVa7tJM9tW3a5pa4=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="grVBS/mD";
	spf=pass (imf11.hostedemail.com: domain of pavee.zheng@gmail.com designates 74.125.227.133 as permitted sender) smtp.mailfrom=pavee.zheng@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3bb8e6d04f8so1715073a91.1
        for <linux-mm@kvack.org>; Mon, 28 Dec 2026 19:18:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798514280; cv=none;
        d=google.com; s=arc-20260327;
        b=V5tdcGJ24nKTWeHATCA5d1givOzzK1YwEx8BrmtBopcOEy8DipVIU98v73uPvJZS8R
         gVyrsRJDic55yf/l5ifzBIMYzZ+BWp9m+3234fQ5VOalEb6Kdwiugz/JOBee37wqbbUO
         SWD5dFM/vcX1MiNQAJ149VCNINb5PBJIABPcp3I9xgUNPTJ8P50/p29aS06PD+T5JJQk
         03gUaC9g1idapt71N988VH5I4Oh1qAbARtfBg7AKYcel8GolzEHlQu62+SF7U10QGhyL
         hvX7Vq9nLgVm2AWhGOWVThCFe0invTZlpDvAG+H65FLvtUaFfDem8XhprtCon9KwIaMU
         ESjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3Ryyt1QEPLSpX4dLkHRIxXYL6ByT+Ri0ZHJ+WCY7fxw=;
        fh=4GPXeB+y6SwLB/HNLFizjZ+kyv3BQ1a79t5ni1ktphQ=;
        b=mivqHxPkorcCNs0Z94Whlf01yTdhVZVIFQAOCqIVr98ZwjhMLjpw7KhqKA/B2Yp4MO
         +i40zAqe0x2G8t/c7aXXaI5MKaT72H8ixqRumDxvJJDB5T8sQqK2Usqld5Wvo2IFeEiN
         uiLWumAbdxY0husjQnCRxL1/51Iqz45R90cA9Go7i4GxsG6FzoNTmUO8eRzy0MHeXLiJ
         WKpDRV48AfdBNptUXbwVe3ZGwEJCWwvh/thYqd1FAJKu+boS3YRWQVsvmqX4/qX/JX2H
         GkiUCcUdoznM5MrPb4wW737Bxd1OHHCl2ZFp8Dlfxq9KUprc+GJgIdnRJaXZ/r8lFvwA
         xHDQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798514280; x=1799119080; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Ryyt1QEPLSpX4dLkHRIxXYL6ByT+Ri0ZHJ+WCY7fxw=;
        b=grVBS/mD6xwfCVSuVB+9sMTgb7eyGpp1+IxTMDoc0Zp7Y+xG8c33jfl6jbJDmnIfFF
         96uKEOhSS+p0hcsp+4TLsz7AJ6TJ062bRa4Hfca1TibMhXtBVCq7vgn/WrbECvDtG19P
         saZIsoaK1iwTo5anbYOPVrlV+CSL1hEJTUS3B+y/3j+dLWbK0/B6QHm+fLzXUlE0hvXe
         Of1Xc+zqvlWCaW9XKEPHrP4BkO91VcAYLIT482yCxTw9EmTkAhe66+1oCyvYC9LpNqKq
         IkWI+FYEI2rVsCfwSU7g4zLtzWAron6BKKFWZGrif0S4KDm5Af/LOxk9ZUkgUHjIIwtD
         OY0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798514280; x=1799119080;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3Ryyt1QEPLSpX4dLkHRIxXYL6ByT+Ri0ZHJ+WCY7fxw=;
        b=QpMX/kwLaYrPETlDoUy4C8ip0fFVeS/UjN0unGlp4gHeCZxEbL0hZoJ1WYetsL7ekS
         nvsmizJqklLK1b4w8xfrvbR/MSEPo1wLlCk9GjwrpcJT5rJZd6hoICOmeNy9bI4oQErY
         O6qdFSOUO4cY3h0c96R89xn/mm/AfFmYYyZOUYvQ1WBULZkOOh6F8ULIfPrtynYgjLGR
         1f2oSw/TxaVBmmhPZ6mQAiGmhSkDISKfQMJedJPnRhS+dNvObgt+QEA8CTU1g8nzGlNO
         009mm2LAhOyFGHm2Xlepx5NVIQfqyvwBLxApKUWTh1/Yv7DKJU+LaupJO+AnSaNdJtwR
         HiCA==
X-Forwarded-Encrypted: i=1; AL+hErENwa2indsGKiHhTWYi1P4F2oLzyoiU237Vdix5kTHclhx+k6e7EqGaNLsJamSeSEpyXXNotSBIxA==@kvack.org
X-Gm-Message-State: AB4q+uFf8yGqm1UyJCqW6VSkb4tn9eYhsBgFnFBCYno5n1wBoNlv2tzj
	5EF8nyaEDjmb4KGQ0poFcodFc0CMxwNZldj6DSP001efKfD/l7zwRtNoFCivnKbYvSLOB9ZUKvx
	4r54XjEBDA/ObwoHZiKCvecQ3hTwjIRY=
X-Gm-Gg: AZFdTZe8UAFz9si2psh67wk7DMJpW5qn5YP6N6pRPXdYpdgVet2KsioATlDB4GvAMH/
	HMPM0vCi4fdUWgmRXtWUVX3yYcAPBh1MVvSBsBLoUVqmVQUTlHVGl4p7XnlhF7KYWk9utNKJLPd
	5opd9n3uE4ehL5oux//S06DVXbm6hT0amiIIex+t3dCeLuguaj3/0+8ttiLxtanvffndFp3813F
	F383r2hheACSxDr3+8PJRoS7yTuMWPaOJD7ZIRzv7PliFZg6UU8krlNpgQQYTdOF5VX7i0VZWsJ
	5eDNbeHWagf4jbH3O6LjGxE7twoRlg+2t2w9q5ap0vb9RC/1qpkCTIIlT2rnD9vk1NN1aRrVnZd
	SZ+IOq54gnUg7oX35dLCLlttYY5RPMT2Pj8ZMhAS1/orgv73z/SoFXbxuKTcuCJBLAe6ZLyFo5Q
	==
X-Received: by 2002:a05:6372:45a4:b0:3de:b120:bb88 with SMTP id
 adf61e73a8af0-430daddbd86mr20479657637.2.1798514279460; Mon, 28 Dec 2026
 19:17:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <ay10-UVMJblwp4hf@bmak.me> <tencent_E1857CE0A7D1F65A624EABDDB175F32A7C09@qq.com>
In-Reply-To: <tencent_E1857CE0A7D1F65A624EABDDB175F32A7C09@qq.com>
From: Pavee <pavee.zheng@gmail.com>
Date: Tue, 29 Dec 2026 11:17:48 +0800
X-Gm-Features: Aa3M54rYpAS9gHn1ExSvYIT_yTTA5WddUEOYMvdDskdUWPHQf4MFA6hezdCYAN4
Message-ID: <CA+razEOV+edoH0GjXw6sBvrXeqbXqLA1BivwR7dPzi45Bq6zpg@mail.gmail.com>
Subject: Re: [PATCH RESEND] riscv: mm: make pud_leaf() only care about the
 leaf bits
To: Jingyi Sun <1045704958@qq.com>, Brian Mak <brian@bmak.me>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	David Hildenbrand <david@kernel.org>, linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: hgn5q6bqwn4yu9qipnaksdcm7hjecrfa
X-Rspam-User:
X-Rspamd-Queue-Id: 037A140005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798514280-315555
X-HE-Meta: U2FsdGVkX1+Y0zxMazjl+RJ3HfqOkEVW/zqrl01k4CVmlu1dHRqboY/fwFUS+FyHLoDn+xuAW4Qkp8Vmj3zahTF3rqk3T4WqJQXQBsQqy4XfsOVcCGhuRxq8nr09w5nCQfUJ/kD6i5vJQN4qtSVmKM9AbjcSqpPMovXF9jWGn2ThalvGAoEtEG4aryQ8dTuZVBDLpIm5Rgkb2vZm8ssB1wEu9o0siSUYSyNpCTJLqDDeFG4l0YzlBW2KNVFobdaQHbsccVniFN4+Foc/8Oi6epwZpYarq2TMuct4W1UyNkSwHBjnKvXYTCIWhjoqjptNoShStpKvmu/YZrU1UQvs18ntoMFyEaKTjVeqZfnTPYUEgqKLEUP7oXqzR2rDTUPoDHXcNlHLVsqpXCmLC4NMkdBJa9XhmL40FAbd66CzQepXJeEIPRgaB0AZNGtcr4SCjFprusXtvBMXcyLO0XKgkW/IzcvZ7DZnYhzePgWuYtqjSF9cqf+fAVmHeWmcxFfCMzuk96X/VFkgGUVEi4w1DlCDJfTPAReb+EfjxAuPrbLZX0BqZAaeZK5WzcWVjc0uh5aG929VnVRmdm/wfRGMgheYpNHDLY78AqLRW/hmnzsRgL+RJuGm3fhFfUVLOmqISmwdy43ZyHgsIPRw/HV9f9L6nDAlIgR7qNno+OQolKcwVX/nqRg9/KyYlv/k1Uq97S+W+ezNW/+rExg7tI8jSrHm+dojsYgfvRn/wdqRAZiAwQth4Zg7cCfPoB4OiZ4wqcZOkgdzWEz6+1Btl8FBUxlu7Ftx7RV8sTwjQFzh02XD3LvafXNrNpvyQTW4g2uLaMVmwVSeV0bjDnVKUdT6/iuYWa64Y0BjFFAewZhRLdK2eAMkfaJaqUjincQX0JMFUDNq06dkVc049IB6heClkVlIjPJKUMS4lo5kQj4Sc2ozAFQ0PqatKPnc+sfVaNfyN8NlctiGrlBLI3XgAL6
 Rlnw1FBS
 zGUW4AzQUjuerO9fSULk5NM1lc0/5cCP1kjtBA+DuXehXmrQgm++O6ZOtDdO+ZW/URSAVMhecrZjtlUsgmE0OlLSIQW+oTMV3ma7G/DjPK1CwKvqMW9IkEE0VGxNCMyCZ212GuT+tdnLApN7KQmU9zmNrTgTUkMVap0zWy+39+ipiYPpVY5Lm06qk9jvgb2f5dmVabcaxXzvAGOEMW4h+kdt3cAjBTCH2DI9ENDBLp4IFHu31nQ/9neHe80offJSN9vrnv1MnG43Q/hw8GK2I15IvrQF6KViBpKu9QSnJZY3UOhYFjN8u3lWgxkrIf9GQalpDSfl3HNKHKK214JekzTu2ljRGsxbkE0Vs0Le3OlY+tRn+M6R/BbfA4OhT92PL9Y5JCwYGxaGTbOPsS20Tir/ZTNAlE5uMMTPJd7tngikSG0q/k/xdhDa3rxgo4SBEnn3qqdo75s09+VTusuaO9BFCSaK1K7g4gwWyQjNPNXhoqhjQ4DCeLcafg5jLWOn5NpAbR6bgO2f23HaRljk/9elYAUbEr1HoW6AsXIDe968mFpNlSv8OsyWo5mgO9HxSq6r108XdazsIpdRIveqBRnfTgKP5gqXVd1PVubydwukA/iwRafD0khqfBtwJZR/miTc//Gqs4p2QbMj7EPW5A7DH9WCNWyTsdBgHXguSMX+cAS+r9nMLuNwXiKx0sKkAqpqt
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 09:34:16 +0800, Jingyi Sun wrote:
> At the same time, note that with Patch 4/5 making pud_present() return
> true for _PAGE_PROT_NONE, mm/memory.c:follow_pfnmap_start() currently
> checks pud_present() and pud_leaf() without rejecting pud_protnone() (as
> also flagged by sashiko-bot on Patch 4/5). That path directly intersects
> with VM_PFNMAP 1G BAR mappings revoked via mprotect(PROT_NONE).
>
> Since fixing the full pud_present()/pud_protnone() contract cleanly is
> better long-term, I am happy to hold/drop my standalone patch in favor of
> Pavee's series once the follow_pfnmap_start() PROT_NONE check is addressed
> (after the holiday freeze). I already have a QEMU riscv64 Sv57 + ivshmem
> VFIO 1G BAR reproducer set up and would be glad to test v2 of Pavee's
> series against it and provide a Tested-by.

Hi Brian, Jingyi,

Thanks Brian for linking the series, and thanks Jingyi for reviewing it,
confirming the impact on the 1 GiB VFIO BAR path, and offering to help
test!

Agreed on follow_pfnmap_start() -- I saw the sashiko-bot reports on
Patches 3 and 4 as well, and making x86/riscv pud_present() treat
PROT_NONE PUD leaves as present would indeed let follow_pfnmap_start()
succeed on PROT_NONE 1 GiB PFNMAP entries.  The same gap also exists at
the PMD and PTE levels (as well as architectures without
CONFIG_ARCH_HAS_PTE_PROTNONE where pXd_protnone() returns 0), so in v2
I plan to add a separate preparatory patch before the x86/riscv
pud_present() changes to reject inaccessible VMAs and pXd_protnone()
entries consistently in follow_pfnmap_start().

I will wait until after the holiday freeze to send v2 (also addressing
the arch_pgtable_helpers.rst update) and will make sure to Cc both of
you.  Really appreciate your offer to test v2 on your QEMU riscv64 Sv57
+ VFIO 1G BAR setup!

Best regards,
Pavee

