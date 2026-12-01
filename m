Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2148606A690
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 12:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c3VsFLZG
Received: by kanga.kvack.org (Postfix)
	id 5A00B6B05B2; Tue,  1 Dec 2026 07:46:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5510A6B05B3; Tue,  1 Dec 2026 07:46:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 43F9D6B05B4; Tue,  1 Dec 2026 07:46:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 270786B05B2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:46:58 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B4561120E6E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:46:57 +0000 (UTC)
X-FDA: 85495388874.29.7A74341
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id 16B4DC000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:46:55 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c3VsFLZG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796129216;
	b=nteaSZXZox3ZLfWnCbOwhue8sxYFV2Hw1Iqpsq7AS2ljB97P1EMZBdo99SWRbhBsxb7tSq
	3Zt8DqS37G7RCPHsnYqXTUmFPoL3tcxsBL2QuFOGj53PLPobSHUbq+tlwMfdV+s8ppXYHp
	5gaLz716DFtS5aJh4EjucYp2SClr9ZY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796129216;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xeVCes69Mf10JYiYbwm8s4JC6knlMOSqFwSwr6ETRX4=;
	b=bT/3THWJjHSs2Kmue7ygezUnovhsZa+MYO5jUY/me5yuH7jWy6cLNff5q1CQzeuMU6lhNH
	66FoaaOjfJcJufCEy4bK5o5dKnqw7F9Wr0FDdBMB2rAUk2VfqFn7sWtPOLNLutXRVK8BIo
	6ns+qjqFz7Wqq3bNpyBYhH9UuoV0CA0=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=c3VsFLZG;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 79CAC623CD;
	Tue,  1 Dec 2026 12:46:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3AA01F00893;
	Tue,  1 Dec 2026 12:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129215;
	bh=xeVCes69Mf10JYiYbwm8s4JC6knlMOSqFwSwr6ETRX4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=c3VsFLZGiqJNIAFhgz2ZQEg/fBfJfvKJVx5oCXdQZljWamwxEG6GzGE34So/PEYca
	 jvpuy5vZl84YaJSQYkDdHSFL4TbuyVIs9iMhTM3wmCIeRJLFHCKrbC9Povyk4O7rvd
	 wvbv14VNXtXfiu4b4NCH5Cnw7dBv4/SdOFzL0YhP6zvCLOHFIUZCJ7cKiq83LUT6XP
	 LzX52/KW+sfBG/nkXO3QpY7K/xD9sNAUDBboGZiUsb5Md+whT9GYJhRM26og8I6pdJ
	 YKF3Gh3e/TTxmw0pTPkP+RsphXNj+lUebyJuH/ahl6SKSSriOo70IaY0vm7Jq4P/qT
	 pAbZ75JIn1mGg==
From: David Hildenbrand <david@kernel.org>
To: david@kernel.org, xu.xin@linux.dev
Cc: akpm@linux-foundation.org, chengming.zhou@linux.dev, 
 donettom@linux.ibm.com, kmehltretter@gmail.com, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, stable@vger.kernel.org
In-Reply-To: <20261201074524.539495-1-xu.xin@linux.dev>
References: <20261201074524.539495-1-xu.xin@linux.dev>
Subject: Re: [PATCH v5 0/3] mm/ksm: fix ksm_zero_pages accounting on fork
Message-Id: <179612921262.21066.12624453181739083039.b4-ty@b4>
Date: Tue, 01 Dec 2026 13:46:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Stat-Signature: j6wgeogp7uuo7pf4a3mko4a6gfkmtgr4
X-Rspamd-Queue-Id: 16B4DC000F
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796129215-789675
X-HE-Meta: U2FsdGVkX1/L6Ax1XHVVJvnL/fzTC/m/7ympPSFCD6D8EgEYIRIsbzGzEfaNYL7REHOQSHICa+NhBRREp/V2Nu7+W8ivY2T5Df8Sk84YEl8NJj6C0iLCDGWEW21PuWfhjgjgf1NIeOhRZ2/nUjcshKZ8+z3iCcxJLofBLxP63vRZvf846GRl6EkjujZC8QXEv0/p1qNKfLi/lLkoqkY6FHnggQi795cj26/FEUiMmVd2FuGYNIn6nfwv8+bVWE08GCr0B/Vh2uNu14PRNstKEH1s2DqdRJGa3Y+by5CG4mQ4wCNPG4dbdkX5P692yUxOgjBDWdDJZOBn3ytWtB4nQXsc0yIXCEN592rJRg2sHsVEmY7pI9zU3eObAyN7yL5Uf/y6FIxFdNKcEoRhgZZpxYxYx8zjzFI8Oj3To9Sekpj0tNsXHbSsTONOeL+6RldXLimK+Ega7h7xogkr9Ldiv8bnnZgaoukXnnNqxgkvaoJZz8VzniHpSS9z14QaNt1blBuWry2NHHlSbXYJs2EKdHfiFni2ugi/1NOQApEf8oijrw/oltUF6ZIALj97oW8HBGKJ1XTUIDGi7Iggr2kalmyjYhdQOVNq2XZF1hDLcVEXynBhPV/zwAqAPxOoa0Npbva2m3TraTt4NYqcYMMyBN92YfwtX+m2Fesg9y55o3vYGY1bZQTFSe/2sbo8MhkQliiwdcpwPl+hdenEJ1oxTc9y3sOsb8fHG5b6n+OcqkOmDVie0tWQb4mhj6aY7gdOEVDr1XcN+bobN7v1oi6rSoHwPv8IOlzLkVA6WWRDiOgCMct82KJiC7Lc0T1tSTljcL12ok1ulCXJILYpy/DUtRlyNi8iTdJDVpl3ku+g0xvKLU88tYFSjlW+ou972Y39wsb3LjTSZPQNIqleBRvTC7SzHZjGihjYXqdbzwnG8TNCPGhqslaGaKcP5u7IhorwthBJwZ0kfHwjWQ//a13
 hNtkL9y3
 sqUOMqiqpvINQxdo4ghxCXDxoGnthNPXrDJaByMcePSaqnLogDlVBgkkcbj5tJf2BnbKLxAu7UO6R/MI/cDrnkZkvjEOBNVm2i2wxLCLguW4bbdjtCT+3CkocF1MFU6MRoh825hWS0hPBzX39bGhYdeaeslCW/JmEPRQGypm7qxf0H4oATL7I+g74kcM29RlknF1BhT9eSVVvwAGH7KJeCbakdHJDJXxu3oPQVa3pTy+K8FaVUnufcjvspFe0ubfp9iFSn7hislYNDBgch0Gic1KKm0+ljoNQsjMwfLOyetlKBmRsxR8G8CP5AWlUnNXQjv2rlNtoL5Wyeo2MpU/6LBjW8Jv6HS4cwpmSS6CZ9ZnmxVDZHtffKr60ykUCdIZ8B+1iPqjJPIUGNpiW1Okz1t6XPHLsCkBn1DQePH+poD20JC3036Wbtwwg2YFMbI5tsHFYclcrXrY7tqbu0r1NMnkUOKTJGMxHamOVt5A2RzNxuHyndaqDA4F4svKliXea7dve
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 15:45:24 +0800, xu.xin@linux.dev wrote:
> From: "Xu Xin (vivo)" <xu.xin@linux.dev>
> 
> Currently, fork() wrongly inherits the parent's ksm_zero_pages counter
> and keeps the KSM dirty-bit marker on zero-page PTEs, inflating both the
> child's per-mm counter and the global ksm_zero_pages counter.
> 
> Patch 1 fixes this by resetting the child's mm->ksm_zero_pages to 0 in
> ksm_fork() and clearing the KSM zero-page marker when copying present
> PTEs, and documents the behavior.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: ksm-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/3] mm/ksm: do not inherit ksm_zero_pages counter or PTE markers on fork
      https://git.kernel.org/mm/core/c/61da5a94
[2/3] selftests/mm: fix false-positive and racy KSM fork test
      https://git.kernel.org/mm/core/c/1277a157
[3/3] selftests/mm: verify ksm_zero_pages is not inherited on fork
      https://git.kernel.org/mm/core/c/56e0ea1b

-- 
Cheers,

David


