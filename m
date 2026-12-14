Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62AB3606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0otnbk8u
Received: by kanga.kvack.org (Postfix)
	id 862346B05D1; Mon, 14 Dec 2026 13:28:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8379F6B05D2; Mon, 14 Dec 2026 13:28:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74E696B05D3; Mon, 14 Dec 2026 13:28:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4F1576B05D1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:28:24 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id AF39E1C3EB9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:28:23 +0000 (UTC)
X-FDA: 85543423686.07.ECB5C77
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	by imf13.hostedemail.com (Postfix) with ESMTP id C3ABB20008
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:28:21 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0otnbk8u;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.200 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272901;
	b=rrtW5F7iFRQyUorv9OTWpDsjPRFHG9nP109nv3YI+qlCH/kgN8aWm0ZN0F4twKVw5E1MzK
	/WnOM+0fj9SuP9zkbaiJ3sTf+9lyshp578ZwdJN6pchg+315/Fch0plsPUBcUJEGpfLRlc
	dwpOQR6Tuen/mOriDI6GSsuIDAGFKVo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272901;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Qc03OVm1CTEfU/pjWPC4faS7rn+/dwgrsSqIpuPIVjo=;
	b=yz7u4IHclqXptsRMCKTMYAHDipk5tJcDqb714nX1IlDnNLWF63ZJpBd3M+aoporb4iB3fw
	U3t2gzJq5dmlexxlQQyiyEuU1HvIRWOYkFaW7+w4K1qdfyQReGP6R8a16Q/ExXxFDzZUED
	01pTS0EhXVmaj2A3l2mk9uFk2SQt7IE=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=0otnbk8u;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.200 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce1ded15ffaso266387a12.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272901; x=1797877701; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qc03OVm1CTEfU/pjWPC4faS7rn+/dwgrsSqIpuPIVjo=;
        b=0otnbk8uEiUsxDW9yj7lxYRNMk1mJ49I9OKPhoPn+QASQjNvvpV3uQxCtfUT8/yrp+
         pgrl9D6jPJkaKmbCGL1qTokK+mUPpQupuXGKG0g+fjm+xnCuV0WCB/0QvBX5PQ7hB30z
         KRcBFzwwELoUT+j/dd8y3Ub/jgHLI4AwVpXvMPUTveOrCrftGOb5DA5fXomuKMTpNPcQ
         nG0++qIkQ8ZIC5FaeIp1A9PLFj6yXw4qF4AmFPwX6WTJAUKO6ZbPBoDTgrOmPiw5Fs1e
         5o/xuPkwxsllDkvlXoWr0fdVrlMRG+Bhn4wgIFhOa9Q4syQxiXc93LTHx9+AVRImmoop
         CDhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272901; x=1797877701;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qc03OVm1CTEfU/pjWPC4faS7rn+/dwgrsSqIpuPIVjo=;
        b=rs5igMpgQZ7Hn53b71ZGA3ss4Ae9LdEehCl975mFMWccJ68/ygWwnnS82KSKidlqdH
         7J65IpKhVW62U9y6rQy9ia/8UbeSQ3bfinbE6dz+JiFJ+HAsZqExosdepY+/z2I4DJp+
         nqzJCMRS+FF09EaMHc1LydZUBTAqG7M3Nev+E5srf9tLGFtGvZs+juMLgxWvWiyaZYDo
         1492mOwLLNnvnmjE3t8vq2xQX+ap80WT7ftLNMGbb7RKJ/SmylyCbzWmfblaXyiUd3FW
         /owo3vOZwKPzsdgTVwbT2iLLvJarxMG6C3HCd8ZS9Za6w/0/lDpdCs4/ePDNAzzBN5KY
         jkWg==
X-Forwarded-Encrypted: i=1; AL+hErH1J24oZqsiJx+yVtJqPD9yHQUDXBqnXYQior/++qkiBBWrop9Klomqh6xgZJ4NtcjkdPpHjkk2Gg==@kvack.org
X-Gm-Message-State: APuU4Z/pD9QBKW9DcDXF9d5Cv9bu28aZb2v+2eD9jIoIRwj0s/NposmN
	CgK2AG2eDHN1EpP8aY0wzezII+8m3P1Dyc6mCRGP3l4WVJn38MTrGhSY
X-Gm-Gg: AZFdTZekQ7mvU21sqZnv8qAmJgwmDaZYH4AF3OIOBHyAn5LtbBITUdcvIqeStcDad5B
	u0iCEnZmbcNxY9hCRUqaqrGtbGSN6jcWBuI4FNuTQswfa86dc0jftE2av/xRo9AaX6e4YI7aJ7X
	P4OLoH/ujXXLTt1Aca/Ulyx29EkB96WmRcRW9AjIYOA5OsZKAgN9RInfT0Y0QZttwly8SDeTpDB
	e5QWsagpstIefhbB6rMLWedeJUznjScLRNw3plvllM3ZNqWsNUsShHsobWRz0YnXyRGBFmRQ0Tw
	QxE7ZGPpqBy3cIiMmE0EeZDkKNzQ4dFe1Z1a7hAgLWJfu4Ap+orsI++2SNWTmHn/nTT/EfHBJvX
	wAIEGdwOb+DpkiKW2lnpClaJx+bvjFAdbXDx+lIYP9jt/zxmuLxuMKqRJ9VUpbx3R74x2y1Qr5U
	oa96mFEmGzbyRr0dbhlx+djzzqX17YksF/3ecpDt8YdVEpG4rJ35lCGSISJ08jdCQGnCW0A/Q6w
	ybdve9S4jNwhptIj7uSJFsEl/PEFuUxTpnEI+Y8cW8lbmyWCnUG+kbomYd3fqW8EzDHzkrOjbbg
	0OzxUYQKP+V8Pc8JWEtxrXybXHt87U86cxP9GLd/DJQXB3fqA2yrdutFqO3Y8vC8MX+60yaUFSZ
	97u8DMvIIzO6mbELJQvJlm99nfJYuNGS46QZeg2G3tu+CnKQsKDi9u+6P2b8bzg==
X-Received: by 2002:a05:6a20:c915:b0:3e0:c955:cd5a with SMTP id adf61e73a8af0-4234241134cmr6598342637.68.1797272900495;
        Mon, 14 Dec 2026 10:28:20 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.28.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:28:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 1/4] mm/damon/paddr: prevent address wrap in pageout
 walks
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:10 +1100
Message-Id: <179727157047.117.7813381870772802393.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 Honggyu Kim <honggyu.kim@sk.com>, Hyeongtak Ji <hyeongtak.ji@sk.com>, 
 Kyuwon Cho <kyuwon.cho@skku.edu>, linux-mm@kvack.org, 
 mm-commits@vger.kernel.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org, 
 Quanmin Yan <yanquanmin1@huawei.com>
In-Reply-To: <20261207151050.88453-2-sj@kernel.org>
References: <20261207151050.88453-1-sj@kernel.org>
 <20261207151050.88453-2-sj@kernel.org>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: C3ABB20008
X-Stat-Signature: srdjkbzfwh1ssz9dry59a7bdsx8bdp6e
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797272901-596314
X-HE-Meta: U2FsdGVkX1+pxYbdlB/gf5CXPpY/H5G7q2/a7GcqYw7mW4l7sEBeYM9+cttb0rlqBEsu9k256BNK2spWEgkysIKMXTNyJ+AuHhqGhxtDTuM1AeQ+QcHi+677T1r6P8ItHouLZgiVJSxAbswVmWaWAzTyJnC25AnqnLOFZRziT64OASVqOpoA+aIVNS6os1LLaPhX1pFKMbiDFkgLTwsj4JQ06e4H/YhMJHcfUuPDVkJ8Km+pbiIPulDv6hXYcFxtBIcOAMPEQ3DWTWOSEDUTDmrl/vXSKf57j2c19TCybVTYGnU7HKWn3xSvTBJ/oAuDEZWa5s4IqMeZ+W8CZK49L5lvqoC4MD6pTtj5smEqSNlQ1zesDk7AKasIqHXiPII1iJNwX0ypVR7LBTflnlHeLDt02Eku3PU5T6xQA7/InqsGDbEyq9Qc4jOZodWzieC/4r6oWWcRI8v6wmzTzh1KhONVxXDP+8NxY9Eoqy+aUXNrKOZa1RpqYjYLLMxp0UmScaPXbhGicYROAmNdR3Uf9ieHlsuECSbg7s/RZmRrYMUnqQXdb4f8V2jI0uawXrZXlQuSY8W4RtieqyWLsJYHACCYR20m3E4ger2ZZHLEMnwgqbi9kG2437/BQh64VubKv/wPLJyFtOH5H2GZpK2HQ/GY95PfV0C9r7wGj3HFTyZkid9874KZvQeTlR+771Nh/eGeaRdLSetlUpAHdHSuBldVzT6xl6F91tZElbsw7Xwh0lrWp80hABBlaZPWCXPe0mvhHaQ3EDS8jlX1/wmdNR6TamtTYXexqYtUgQ1jmuZFiPTO5iTmgm4IvpGoWG9K3804qqMnUF10JUID08vv03C6dyZnijrn8y2ljRjG78GMU+xyZB3qIWhIkmssA/s8v9vzjEi82RlXM/9k8o3KN6SwLKo0OA+EFoIia4xV6qLP1+H9oLHvU2UMRc8IfvEQb4zZP8l4tg2LdDz8ppK
 4tvkCEbx
 4mPbg3Rz8ctCwZEX+wK6PQ7LPsUSInDjAzlp8jyZOw58hvjQAD53PQSTJDJUi1yu9kskZKv/2bx2hmPiIsgerA5keaKjenDVGtz3X0GUIxSS7qRN+E+3lsbHMdZVvEc2jVXBDHUv9OaJXtUxthvD+bUyXb1ldlfZQLmamg//00qOopUzE2ljEU6iETuL7OMcb8XBbfHeTOsjVoqeprW9/eUqNSjcwkBv7TrNs6vt9/fS1MGf1IrVotuN9XVCL6Pib+DqEAE1nV8KqEG6Qo8I7akGuocCGkq1bepeAoM8JwUjKniLoZD1DR1p/WKmMK5mA1sGFDAdtaUlVeHNf4MRGqzbh7xHclHYoeDu4mobDb48BzBC+beqA8L9pUJkfqBVLYXF6Ilnp4kG9q7toQsJWhmHG8Z8JbJUEg85ujpLuZVhpjucHKRNxG5ox4QoYjnHbmMr1SItpbLSb+/hUcbl6feuKI+MoX7RXEQ0UDUzDwiqYgrCgEU0PvN9p5RjgTDvSlnS6mRqiUsnLCnva0r7R+Okw0vHCVqG07gaVwVOFmWqQPgM9B8G2JZNTFU4vPmNUZrnK6Bj+ZpqeCkvauNDsSSVgki+tnuUY/rkp8yb2ei+pTa/D5Cr1maf348k+oGbvBXUJcCvbF/u3fQhei+ZrWCi6LA1P1CxayrrLJw2Hd0cLo+iuNVgsp2RhK956Vc/FnvMYRLnco8J7zn0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi SJ and Kyuwon,

On Mon, 07 Dec 2026 07:10:45 -0800 SJ Park wrote:

> Calculate the converted end once before the loop and saturate each advance
> at that end.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

