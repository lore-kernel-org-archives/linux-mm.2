Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0FBEC606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 07:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hdmnsMXg
Received: by kanga.kvack.org (Postfix)
	id 09B666B05B2; Mon, 21 Dec 2026 02:51:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 04D286B05B3; Mon, 21 Dec 2026 02:51:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E7D216B05B4; Mon, 21 Dec 2026 02:51:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 7CA4F6B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:51:43 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E8796A1397
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:51:42 +0000 (UTC)
X-FDA: 85567220844.19.DED1EE3
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	by imf14.hostedemail.com (Postfix) with ESMTP id 05F1D100004
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:51:40 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hdmnsMXg;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of liusamera@gmail.com designates 209.85.218.52 as permitted sender) smtp.mailfrom=liusamera@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797839501;
	b=ItGPqCQ85Pn5zTguR51efHcmpm7RMRN+KhfkODoUM/40kzUkgS01c0z4vOsP9loNb8RCTN
	gtCoQQBnEo9uQoxIIVSPn3d+ur7CvFfOtvhHT4QqTwIjxeRE7guvNvO4D2tMvNGyg9UPyg
	syFDgCg76zXcA/8wROSd3+cTnoWV2FE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797839501;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MeltlsyOt6/kNnDxHi2fqSBgzieBG50fy1MSBWX2PAQ=;
	b=iUPfNYtbbe6HWThyUqjVO7z+A3Qc8sSv4ZwUejeczBn1i5hIuIs6TcBwzDEpDZ8VggQExr
	qbu+QTOydRl7Matyo7+uNbs2ENGtCItUcM/RdtyLOAf+YIpZAqzbxfrn67teSfVkbwhP/i
	GjSQeRs24viE7VS7Iid7/Wt67cx7fGo=
ARC-Authentication-Results: i=2;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hdmnsMXg;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of liusamera@gmail.com designates 209.85.218.52 as permitted sender) smtp.mailfrom=liusamera@gmail.com
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c59a1620ef2so239864966b.1
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 23:51:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797839499; cv=none;
        d=google.com; s=arc-20260327;
        b=NZLbwCHBF7YxNkKKzJl1J1cNC/DWEhr/8xPub5Vj1mx2CR2NMkXewQl2bdioUJmOo/
         I5flyF1AKDxMTMqrNJ9XKuGfumz9B1+ALFdf76dvvZt7bBJS26fKQ6DpDzXbOuedt42Z
         VWl5bCgazN8barS/ndmqKXFcFIdvzEOHJnVlzI+dG4sCIuytzynt+4ZZ2h3p2WJzxQbn
         RGmOeOP76VZkJlsDDeT/f+EWyqewYdrEM6V1PdlKRM5qirb0S2Gaf0hBQTzsfRsFpUe0
         XEfPb0CrMgJF4BPJ7VbrXzh0Zub6xydWbwahlI+WoIjSoadNwKUehA0HMabgrl1jOmn6
         W0cA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MeltlsyOt6/kNnDxHi2fqSBgzieBG50fy1MSBWX2PAQ=;
        fh=tm72qHcSNXsSYBbTYqw4lY29GkcSIO+EV8TeU88lD9M=;
        b=aLHVf1IJEg3PndLbbuqCecsorbOlvZAmL8JOzNEbbMp6pw7yTqZrQgQi2T4Ji/e2p6
         AUgFd0ZfAOuDi5FheZs939ctOg/YdLaLLBI/pjZ3qfuGKFUXDnoxt1zGNDZDjAemdLDL
         5poijPJ9RrKblx0zFEWdEMQ7ougJIF7db8X86310Yx1Msdphq7Iw7k3yHD5Yi3wlbaGQ
         fh7YvmXg3ODX7vh62IRB3cuYp1+TcfVWddms6r0jydiqNBvrc/yd5vV5xLQaJPws5VJH
         lROFtuMTRA4hWdS/o9qiyz8mgj+hk+sXRKRZT06cNUHCkbFxGINl1Unhh5Yh+ASOOQC9
         yOOg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839499; x=1798444299; darn=kvack.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MeltlsyOt6/kNnDxHi2fqSBgzieBG50fy1MSBWX2PAQ=;
        b=hdmnsMXgC+rKABHQrAtgbt67AsHzOBoHuEqMrNN4WLIeHI+V3BABz2c7Dot2RtWNkt
         tmETB18QZqEsIeUtmotXoujqcS4wjsLgNU8XFDLRvepdIRr0eflgUMmb5PPD32BwdR9I
         DHGPgQgekijR4HDuXOcOdCWf0QOt3Z6iRg/XpyeBS+toNN5U3Ne0VbbTQ90jRjOgV/Ju
         Wx6Cbu8XzmglDR9/5p/PC94dUwk+175t4yWP8x6oe74c/7p3Syoav+wz2n4axn0ZFZy4
         +laS1bxWUH+7EDUTzjVsEjiQkQ+6Wsh/vbItjKtDU2pYmCl5nQIsMu6SNcLmOYwgsg5G
         KgoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839499; x=1798444299;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MeltlsyOt6/kNnDxHi2fqSBgzieBG50fy1MSBWX2PAQ=;
        b=cx13P6wZ/5FYmKb6x3R56SxIM9jFp0NLJd4QV2yl59/P9CEYCGggNK9xySVAjtcfiB
         CpwgynJJP6GS7eTOv7nA28O6hvnVxwuOy8ZW5sG6lxILP/UKop3sOU8Pz3BcM17xWeTi
         kTD2uMd3seLOJjGlPA48utRPXdGXRz5zXCSRDYOE2mmjUtkN1gC+SA09+13DwwnLHZLu
         9QjagKwgB+P3JDfLFq5lQb2j7GQVe9ek/1OfaPUlIZA5iNckxwRpNMJz3/Cr4I9r2fSw
         0GXeW0pjKx5jn4Am6YHkMq9iO/5PZ3zB+ROoAPlmrmDw1zbDlI0N+yoKuwKzzCXRRj16
         ytHg==
X-Forwarded-Encrypted: i=1; AL+hErGjmVpul4m1dhTChHXEewf68b39+zf0T606a3s+8ENocG2e6m4qCkGmS9fdF9YW7oYQkzdkQgOjQg==@kvack.org
X-Gm-Message-State: AB4q+uFNkIrGyY2HjqeqbnKTfTlNwFy1RMlAfNxpT1rfbm+JNzcXLg5/
	qhTFUtmeFMoFXvna9NWTtK9w+bJLxQqeDx1VvMf4Qz7+qWFHArBNiEO7oIDYvMmxXFQ1t3cglky
	LDq5N4cnZns/5Tohhamw+R+/lghfBo9k=
X-Gm-Gg: AZFdTZeLh/rCwGCdnFHxojFUo0/z8N/ElIrXALlhpIz1WhPCB84am+C7QOkLSM229IO
	Btx+GSA9AtBV+uM+DpUyirKunsRlXms0dljmvAvMBin8on4WoF7R+6f3NY4C8qeYC6aEDzEHXLE
	IarGU9plwla1wMXOupzeNH0Gv9Sf0TrWsuIQQP5I5Epv2bHzeN80YMnwzpqoYqMaxwdXW4bq8AQ
	ePyFfVkj68//XelqlwOCJbjor9WIDLoSNZMmqMX6hZQmNzYS96NbqlY4MrvPyrO212KPqTEx6bN
	Nm3mA8Tdw1jMxdot0o2jJ6mXaRN2uoKf9tafYYiD2H+zlhdbAcnFxFs2wG74SFsyJ5NWiraXSME
	HmmHiXlo6RRIxU4RJ71OHzv1prZDxi9SuCfC+vC0bdMwBv69uWOb6MyfO9gM=
X-Received: by 2002:a17:907:60d3:b0:c55:448f:7d8f with SMTP id
 a640c23a62f3a-c599c79d212mr396706766b.46.1797839499212; Sun, 20 Dec 2026
 23:51:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAPPqa9=kRy7uJhAeMC+3G23nPgEfaf1+Fr4xEip=fh0bQffhUA@mail.gmail.com>
 <20261217050948.160703-1-sj@kernel.org> <CAPPqa9=dxMs-v82Ywu2aM_HOV6Ji+RH+OB4V69TH5r7BTz+T2w@mail.gmail.com>
 <179761627632.1326392.17995499648514288394.b4-reply@b4>
In-Reply-To: <179761627632.1326392.17995499648514288394.b4-reply@b4>
From: samera liu <liusamera@gmail.com>
Date: Mon, 21 Dec 2026 15:51:27 +0800
X-Gm-Features: Aa3M54oFHtbUCcc-uO52fSXTJiYcRhjffvNuigZkE_h001uDJUfDbHKRVJl6LCk
Message-ID: <CAPPqa9k+wxWtRhxaz-nVcLzVpNX7ZaRFN=24FSTuH2U5sSGNKA@mail.gmail.com>
Subject: Re: [BUG] sched/numa: GPF in task_numa_group after disabling memory tiering
To: Aveline Noir <jm5905938@gmail.com>
Cc: damon@lists.linux.dev, david@kernel.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, mgorman@suse.de, peterz@infradead.org, 
	SJ Park <sj@kernel.org>, ying.huang@linux.alibaba.com
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: 1q8wmhpbpmy5qb877c99rmgu6bierb1n
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 05F1D100004
X-Rspamd-Server: rspam07
X-HE-Tag: 1797839500-987626
X-HE-Meta: U2FsdGVkX1/8lIWdvpLtf7KbuqAt52hPnlxVUEWYJdHHLHL7OWhZ8qvqyIKi2Big7Cd3eCDu7l7RX7+SIhoB4EYngVuhIfImcFH10cmXLBDAWRdZoDGA0vlG+Z3X4sCVa/dw4sibc1YUmQBrvKp4HWliPLJUqgFNpVwLDFUFwN65N7NI3jNQgjO8AxNkLjZSVXYL4FJE3KI2tP5xltWNFwF5n+SZwA8hd6I1FRaa5b+AIchHf/1GH9mzNf/o/6WF54zNg6Knflsj0iIEmmV92Pc7in7AillWFk3Q4wbVAgZG3Ep3b2qK+T5EmyCYUld0puvmJDxHgRDaBS59ID7VV91l57+5750lGQQGDbmpj3ru2913u8smeNaG3qf/g3zLHaQtxf/rXF0ajvGly//S+1AQ6f/eELR4UrHGcVxXENKM4jv0z2PVo2pNPy0/YGUxLh5CXrdu7wTOBf9jrvHB+c/gyec28odwJQARfG+cqzPEfQlWNlYfIS1rbWRLoYt2ckNfqP38fWBrNgV6alyN7Nl+i7u6XiSx3j/ceSomovJa7El2r1PVNWmXI0klmgomNtWG5Lctw2iFyhgTjQO4AtR3thQfyNcf4CWTu193cLP2IbS06D4K9TxQyQ0fRr/YQG0SjllAkVUI79hJMYAQqrDucQhqeuSJNYCdocKzzqcqS8zFw1I0abSD5+puMdViUwXjUe3Yz3IQz3hCg+9CE/S0cOM+UO/8Iey8ranBC7KhX6+w1ctl8KktOOrWsr8bwHCHHJnAHl/WyJLYsVtqeHB21hzbDLnxTCE1Cfpk437H138F5ntIqGxJCO7+Cm8fyTu6L8pWd2dUCxlZvqTX2n/cS7voB2GcuODCqQRI6zXe+z99RdCgK0qRTVfQgL1xA949hvugxvSvY3t/q5Y6fjHsZPfiUQVpOD1TfJxXGUtGtqqoKYDbqIdhGn4nVYFVWEBHp9lzV08Jf1B8V9n
 FA/9FHiQ
 nw7uwXRJO25Ogbh3z27BbHnDB5kwRWONgGcHnVn9Jll1XyePbfxPMIBI1nZVAxZqTB2yYVMu2K1GDFWsE2RU8pjKkUUdKYIPD60av/jeenjPPWDzdzFxKylfIy5ZCu5txIAz0gdhtS3PPuMGofORvUmU9zXZNb26C9NfzGwxLuZIK8bG6abDKasXy0eU1Gzxp0rAo0bKimF9WVKM5eWsloQ8wXq2fIU29FndE6uqGxlmpYFzfU6aZTe0r2L5wlyz4tMDYdoNcsa7+G9T22DHogiE/x924VvUdVVL0J8GgoHOa/EGoWf0gas85hVTmysAe0Lels1ilfwaS0BlP3a3zEXl0mRF6RUGKQ7QzFrghSWfGNQHvHKQeXhzp2/XamjO5EVkI81t02eYRMLqmEKiBD4uQ24BoJFKPH5AHRtz1BOV2Z8Jy0lQ2IFsHxovcZGB3jvB1BV9VwhyOhPXDddrrF0kFoQ6Z3w6RtNCSKRRuOTedBaG4BuuebjrbobG9H14YLdGR6hFH4KoSiAfxJF+k5AZvmCcOgQ/usM3L/LlzPZ/QUfD3dj2dBBfoyjCO3o5MIrzWKL7oQ8s1LJcF+rzzxGNk0AYTxUO6j/IF+l66dabNbknYXgiTjGr/PABJ5REOcELP9x2mzr9Nie2QQdx0W9BZucRIEWvOjd4jjEbkaE7g2aWeQoT8OySvhj/38LfeWzHXq+DkHLGEtdQdbICCMSUs6A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  Hi Aveline,

  Thanks for reproducing this on mainline and confirming the root cause!
  The note about the first access needing to be a read (since a write goes
  through wp_page_reuse() and resets the cpupid) is very helpful.

  I haven't started on a patch, so please go ahead and send it. Checking
  cpupid_valid() for top-tier nodes as well sounds right to me.

  Please CC me on the patch.

  Thanks,
  Samera

