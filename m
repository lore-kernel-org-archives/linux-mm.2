Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7853606A681
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 19:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=OXnx06Fp
Received: by kanga.kvack.org (Postfix)
	id 6EB216B05B0; Tue, 22 Dec 2026 14:02:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 69BA26B05B1; Tue, 22 Dec 2026 14:02:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 563B46B05B3; Tue, 22 Dec 2026 14:02:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2BC9D6B05B0
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 14:02:18 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A8851A155A
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 19:02:17 +0000 (UTC)
X-FDA: 85572539514.21.31A420A
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	by imf22.hostedemail.com (Postfix) with ESMTP id 9B452C000F
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 19:02:15 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=OXnx06Fp;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.54 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797966135;
	b=p2aeM3+t/5Yo96VdHCvC4hYdmDb2m9zZVmpA4/05BBSBsJe+1G2SdPVebRh+s2mJ9DGrHP
	T1KAlhLrhMlYw89WSQN2hUunGbAqpDmy9zNoQ/mOnnZFQnOW5+6fOptjiO6OlYJHAQKMYk
	UEWZn4qAnQjlGS2PHduLhAcs8K9MdnU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797966135;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v+0hyWtuK0ujsdT/knPgQsdsPE28zC1v+PVmuh2sg6g=;
	b=BUJ0+l3tMozOrY/BeLHCdwmtmYdg0INgXZQ+eovZPf/4AXXNZvOomGHJPKpEFemTIP0n78
	narhPSN7Fj2Hj2LXToAy0iBxzv8Wz4A44hd5QatOUUJArc6cHHEk+ssla0Cu4abEtU+oM1
	2FYCDKMtXqKoSHwBfS2wNCz6kzptHw0=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=OXnx06Fp;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf22.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.54 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso693957f8f.2
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 11:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966134; x=1798570934; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=v+0hyWtuK0ujsdT/knPgQsdsPE28zC1v+PVmuh2sg6g=;
        b=OXnx06FpjPg/Bzx5y4iuRomxJ/aJATAxgmnvByHWp7fQvrQSdsoAI8xrULP54rqjpU
         9dvSDdhxzl6te5s6hAX3eKSSFfkrVrfklqTm76WTNet36HgNWWfxUlKYqdo4qHZdgB37
         OmAd+qTuPmSgYUszBOBwpkUpsdRfrabVV0v+I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966134; x=1798570934;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v+0hyWtuK0ujsdT/knPgQsdsPE28zC1v+PVmuh2sg6g=;
        b=Q6iipE4Dn0WZ2W8gSJ317vRxCzR9eyBDOmTJSLU73Pe53Mq6zHt3hZc2YVom9+E7VM
         UHj+mrjKp4EpXFVwLiVTtlIs0QO/QC7NhBeFvYJTyqCQkzwWIja83tyB4R7J200/eYC8
         /sDjsgMfRbalhQwlhnhboCorBwb4xIBS1qzRv0PlONWozH2OmjCyPCuYOrxQu5sJmup2
         EIHFVysQipd9Qa4yhwdpXjii9CEzL84xQCdKZLOpdbdOjP6+ro+kF0YLSxypavyXazOC
         pNDaxsA9o5CMOkmA4RX5XYMDTa4J+iAt7rnJhsDiBz6BUWXr1IvREupq0Kih93pfXmW7
         e1Kg==
X-Forwarded-Encrypted: i=1; AL+hErF9+rRGOmZh9iqcHRh0yVGlSwYosZgy56b/v5a2VoI8xT+isZDlhgKzNui5PRRn8FDa+EQvriZG7g==@kvack.org
X-Gm-Message-State: AB4q+uE0OU5LdBRlFOV377upG81VaPcvR6PzuCY1aqHqB7vTy6Wac4/M
	XB3oAkvQnSRIpqfRjY6YW5Zh74xmo6YCWza7nH4vwCvQOmD+Hapmt0rmWWvdHu8ELLc=
X-Gm-Gg: AZFdTZcUHy+qbbn2pcFF7gO+JF0O7HsOi4Wp8R8iOVYzV5vYFmBP0gIvsKpO4ZjYmkY
	LFKawAy1BXmwGOzcj7HOCPt3LEMAvXrXSG1+RT+4wK4uNCF5VLGBoBA7GQScbBXOdXXNqFoVVpE
	MV8Xi6aAF7HZgI4sn4ooPFoPz2YLCz6XbGuaAxSnRndasyDvYkepEGp/liC3MFdophKo8dSEjjb
	OZQzxwhuQUbTB8z4yIEFTBiCP9QRhRfkskAe3skYMnf9WnVCM0AwlHjcjbKFIEA6vrklP8GLl8B
	JRdy6a+KDbbds1d4aty2WALskUkoikzxROBwoEvB/gp8t47lrOuwyAG7u+uv1o2uHgAOvsNQBQ4
	uV2sMlMdoSFU0pwJiAgdvzASXsvX9OoC7c1CnZVKzlv/pvW7WHjKMHXbHOVqh2Pawu6wz3/osTB
	Ia4pz2sQu1JsfLaB87j13ugijlLibJ8fl8+KSEdyF91JuM/ctgzt8wB2CUrwC2Uhjk/wG06cRG8
	4DkV99YEaLRfX8xzaEPsg4iAUllTcDy31WHMGcQxEKIk+GOfp3E+/M3ZysMkQTQNCtPfStaBZ4N
	N08mcSmcuCSkNmzF/FcFQPEY/HIhfoJat+wkaJw5MBDhU5WQtRjkpK4MJy+GhFI6ScenUCkQhXy
	oGh2oVlZNWeQ7osyO3kSNHSewNQbN2f/z6sZb5vmuNbBKWZ6JiV+zlZ+7N5SJhLW9+PrKURFJoa
	582aXy8xvCQ8FluG0MkEmaG3uuvTCIqPkWwRZ8aGHozBTPn+PxKt1Ryfn3/tQoyPyBjtGmn3onT
	BkQT6Jpha44lg==
X-Received: by 2002:a5d:5f42:0:b0:4eb:4466:be3f with SMTP id ffacd0b85a97d-4f00e1d930amr5284094f8f.48.1797966133754;
        Tue, 22 Dec 2026 11:02:13 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm15842459f8f.6.2026.12.22.11.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:12 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:09 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <ayrJMW5Q2X0xQRRf@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
 <179788894483.2551658.2804947506470647308.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179788894483.2551658.2804947506470647308.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Queue-Id: 9B452C000F
X-Stat-Signature: ijjj944ye951zk5hrekerswjqyfxep8e
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797966135-776878
X-HE-Meta: U2FsdGVkX19E4ruOH2rkPNyCDAJUGRH8GSDMdRAKuolLmF7qc/hrvOdQlQtu3wbd3s6/NGW1H2s+h4V3EnGIisc47xtKXS2oclajkSKV4yYJY6bFEjOWk5n8jWM9fRJpz2FS1k2PTBJqcDt03maFsDMRssyeAA3IyWg7RRALRlebP4NEKez2GukkRvMecKk0Kirpel0SSeYqVenOdwRiyIN+R7BIo8861FGMcYswvD4efqg/vA18gxz9tSNlgfSWYyWu5WKHyVHMAT7m/sODvotW7Tlh6LBvMClUGIqxaLSyHmqXIA15u9HQym7tql4PZ8eZ7Lcm8hkB6Rv41MRB/GIP5arJyFZWcRvRLDSpwN5ms781zGUdf7cDs7IMsTd7NAZz2g/cxsSXwp5b5WlPCLdfDpsJK/Ns7fzkQkUBxXu8DeprpuTl1A5NVARWxVl23iLtiB3WTTwdnQHoOKhNGB375QBpPBXawjLaY+FcrkJ8CNx1mAEknLUGrFhPJnX+yiynSTAGsh1RA/f7E1nOQ+6EgKzlknvzd/hMhwxNWH6d3q+8mGvpzvyNPuGIxJX5mqwP/wDMA+ct9PkKWXgP6Nq5chY9LCaVDjIqnfDw4vliOd3cQywrJ+0CIZLedrm/1gFdaauow7qVCtoFeKlo96HAyPvw29KdUH0NL5ZgzSTWqfhrbUdX7PEX/C3YoTNzCfFkG8sevUtqHh0k69k9HvtUcXCFGPbDGu1KMAwUn2IY7WVfLa13BcmXPhpiduzkcL8ZrecpvHlX0NH1xoDLEvThIoeHTrW5+Ycot+fkcrvv8zN64c4HwTTVRkYF2hoyWaWyIiMdD8iMBVRIbb+i8wZN2cTvm+ihBvPjRlgZYLfMwQ0qacVSWVFgT/UyzCzq6glzT2iAJlywc24WmMwpMBONHyYG9wxgnuxcbAaYkdmdcfe0T4Z/CuF928dkGuPCZs+8JmZyNZsaK+BD1wT
 cv+F6MLG
 +YW8kyjizOaaCLQ/ZRWSQE+1jJM5VUPBLRv/zrIaF++hHxP3cgSrsK64OcP6rIhK5mwUjDwJSTQeoVBuMgNzYdNvbYdoXEHV+Y/p+PCTNgh6hvRIFAvAsGMR+q/bUgtNta/j53l6922awWdInIPGiErr6+/no7oSn5+vNqEUQhsCDlQYocfd2g2hYbC8r7l7LYxz1GYp0kAY3zt6YTZxpwNB2kUFmG1J6FyUuxipda9u0v6LKzg15SqPsQwET7HRqzBY4h2Wi1YO2yzntPvvuOiDpviBCDH/VTz+smiQErGUF0h7shoo0pdegafxeQGbIqFaVI6b5xsKZycWhqbROjXydf+acdinGXDMtYSNDKMuR2GCbCxerOTM9ESIpfplulYZoO3TyAor0mlDZPJMZn+IQipsKuJv2li8eYTPuF8RWw/acTi1mIY9Ws4N+VmlhIZGsFkRNpqwK8AV9EA7w3BYcG1yziD9n7yUJGn3wxunur/ivrTJJK7Wk50xs50q3l6b9GF1qASl3Dm2k0svAjcTu39yOxQGminfMX5h5vVYpLdXlhZh6DExPLeplXbetxBZxQm9rZPiK93d1x0icDK4w0ZjFzuEIcfjVvoQZJD9OuhRV6jOnjxpEU0TSS6A1vIEzVjihf3N4OhQtnXTgNjhDbJSDxdPeJakPfSJ7fmA54sQaUGNU6Z3RSqFst3+gkL158tY/Jw8aSygw2sZipUHLrg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Pasha Tatashin writes:
>I think you want to make this a list to avoid thehtmldocs indentation errors:

Yeah, I'll fix that for v4. Thanks!

>CONFIG_LIVEUPDATE does not depend on or select CONFIG_SYSFS (and let's
>keep it this way). So, let's gate this with CONFIG_SYSFS

Will do (and for kho_sysfs.o as well).

>Nit: please also include <linux/errno.h> for -ENOMEM instead of relying
>on transitive includes.

Sounds good.

>Let's call this directly from luo_late_startup() instead of relying on
>the implicit ordering of late_initcalls for these functions. We do not
>know which one is called first.

Makes sense, I'll do that for v4.

Thanks!

Chris

