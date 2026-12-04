Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF9CF606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 14:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=ANiuAHuI
Received: by kanga.kvack.org (Postfix)
	id 842436B05B1; Fri,  4 Dec 2026 09:36:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F1DA6B05B3; Fri,  4 Dec 2026 09:36:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6E0956B05B4; Fri,  4 Dec 2026 09:36:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 442836B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:36:40 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id A278A140420
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:36:39 +0000 (UTC)
X-FDA: 85506551718.11.548D177
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	by imf30.hostedemail.com (Postfix) with ESMTP id 64F5C8000F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:36:37 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=ANiuAHuI;
	spf=pass (imf30.hostedemail.com: domain of hannes@cmpxchg.org designates 209.85.128.180 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org;
	dmarc=pass (policy=none) header.from=cmpxchg.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796394997;
	b=ne4c0cZDsykTNF4U5Oo6DPYMbFwU/8L8Lw3ordTHWlyb3ozpE/lMRbwRjPOUmRyOFY74XX
	s69993YFj3p68NAC6rwacG+R7xk7n4SWTIoxEpJFky1neROjb2DXcBwv1R6Ubshdx4d9y6
	z+O0Wm/sbHUuJWKr/tnas/veFWknwJU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796394997;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0Kx7N7LD5/LbVyJB0nsJkb5xPyfSlXaEOSyKTCAW/iQ=;
	b=yNIURVbld9U/2P55HsRFqXtbjWLTERc/wFpWT9YEvJPnnYMCG2HCITcaHiX62852SAQu/+
	cURXkej7Oa6u1lHkNOn8qoleIDRNAbaRba/jLyT/t3S+T6+koLhv3IYzhfxFLK2fxiXK6m
	K+7K824cEa7/OrktuwOICh0k0Cif/Og=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=ANiuAHuI;
	spf=pass (imf30.hostedemail.com: domain of hannes@cmpxchg.org designates 209.85.128.180 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org;
	dmarc=pass (policy=none) header.from=cmpxchg.org
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4d543b6b6so6210247b3.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 06:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796394996; x=1796999796; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Kx7N7LD5/LbVyJB0nsJkb5xPyfSlXaEOSyKTCAW/iQ=;
        b=ANiuAHuIMssgOnzrsN3kvI84qBt56I5wTxQBvxpXXhAdtXXD82kYZtQ1hCs4A5Cu+I
         w/LdyKKCrNhSsuc+tHHildjoYR3t1G5rJl2o49ysbqqvRAib9n2gy4vm0bmDsELrXyVL
         FiCHlo6LusSyQWptkxgEra+vM15Jf3wv4EsK1cCadVKHCcklz4B28ToFsr7KLAbkfknN
         rvq5PyZU9k2E9F29O6IfQYgIM83YIwoqPvFFzghK54nws8qY87maXFp/SyC/IUfGfsqm
         1QSCiyZvk64Ca8rPyYmd/6+Zuyo00d1VKf1L+/LbPQbckLuBD9pppvZvOFFf6u+J2qfz
         i4yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394996; x=1796999796;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0Kx7N7LD5/LbVyJB0nsJkb5xPyfSlXaEOSyKTCAW/iQ=;
        b=mPgCAEQUpm1jLBHFgpNOIhQWStcbceOjVMBfwvQkrfMZRL5rCsAcbc0fl6iN2H2+N+
         i1Y8Wil9xZJgl4wEaQrhLZdC1j9F9AbfMEWEKPPvZ22fzRBBVihMUexo/VURTqGjxSJ1
         tHhaFIBJagwJFl3K+XEhNsP8myydN4EeyfuixLga6bXcOMyvMDiE6E9uwlcIZwuXbsYk
         s3mJxNJU5gFZzcWCz3BJEGtwVksmxM56n4tUhH38YmmuCQNC9aGveUfX5iweNZm5yEWH
         Bt94Ibythi/gK1cpMgKbGEOv4Ob6+ZeJAY6OxfuXVzDJ2r/g2nN9m4BLoQMWuN43P+CD
         Yr3A==
X-Forwarded-Encrypted: i=1; AL+hErGgXXxrlbyokUabhxolGneOBPDP/473dR/sO0S+vaHw01gFhU4QJx1J+H6d3R3b/fMRq7HWQ7cYJw==@kvack.org
X-Gm-Message-State: AB4q+uErxJ6cxqyoG3QkK5ohriSHNfFS5BOuHXL5rIxN44VzBwbK9sRF
	Nu4H++JWWf+zhjJ/q6j6cKVXwEtrhFBIuFQq8LLSOebyUAqk2IkIKvJFJQOCcvJjd58=
X-Gm-Gg: AZFdTZeCQenk1hJQRwl646Eu5KTxwp8P+oLb52IJXrTh22rvhlEr3qGiLVegVyQoJSE
	42bgQ0QlVBohoqbxlecyU5DZprx/PYhJmU6+dYFWl6rRX0WAZtdoTlIipqfuGwfaK57Aw0hnV5l
	1rFkVDlpLx8UIjpoFlr79Yyx8mzIRXxKmJkj2lF7V8zPqiQkXcwrhj3Zy2/yEsdqLb5jGrwmQIn
	9SvFMeHeBTcKLHt2v0rOAtHQHOr1uUXIMGwWPTZg8ZXgBF98feUCRxkCq1nXlzC6L93QimUBbbz
	6QkrUNrCS7OmKuO0z+hMSyiW/FpVjWfW8zpSgLtGuaF7FKY1riDCT0FMROkAu9GGduR+S8o7eOA
	4O/fiTm+6aTa1sq7M3Eh0wRkEw9FXZbk4YICb7yQvXl4Xfl/0mcHaEhjZebnO+tSmgi90cx1xsK
	nRIWQuXZCQw5JldCEYdWi7I5eap/lfH7EgdmSlXTdT3c3YPuw9lolAmv9JmAoCDNym92a0oSmtY
	60Xue3omzKRcIOQTStqruSdoUx5XyFTuJ4V4UWxeJ0ClL7N5LvMsBxWmd99fF46bCSEbgdF2plZ
	KgRee/ey165ObJwTdbybz5pMZg==
X-Received: by 2002:a05:690c:7105:b0:8b3:5b88:a20a with SMTP id 00721157ae682-8b660d4739dmr9487137b3.61.1796394996342;
        Fri, 04 Dec 2026 06:36:36 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b658c45ff8sm10307287b3.0.2026.12.04.06.36.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:36:35 -0800 (PST)
Date: Fri, 4 Dec 2026 09:35:48 -0500
From: Johannes Weiner <hannes@cmpxchg.org>
To: Qinyun Tan <qinyuntan@linux.alibaba.com>
Cc: akpm@linux-foundation.org, mhocko@kernel.org, roman.gushchin@linux.dev,
	shakeel.butt@linux.dev, muchun.song@linux.dev, mkoutny@suse.com,
	david@kernel.org, ziy@nvidia.com, baolin.wang@linux.alibaba.com,
	usama.arif@linux.dev, david@fromorbit.com, qi.zheng@linux.dev,
	yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev,
	xlpang@linux.alibaba.com, ryncsn@gmail.com, gourry@gourry.net,
	cgroups@vger.kernel.org, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 4/4] mm: zswap: mark the zswap shrinker
 SHRINKER_NONSLAB
Message-ID: <axLPxM7DUjURvh1T@cmpxchg.org>
References: <20261123105334.2524066-1-qinyuntan@linux.alibaba.com>
 <20261123105334.2524066-5-qinyuntan@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261123105334.2524066-5-qinyuntan@linux.alibaba.com>
X-Stat-Signature: t5kqbwbkpziruzhju7w5ypb7cpq9bprz
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 64F5C8000F
X-Rspamd-Server: rspam01
X-HE-Tag: 1796394997-395175
X-HE-Meta: U2FsdGVkX1/AYmEuMgn0tpgvRjT6N3RY+JgdCMEjlbvNcyuo0cv8yIqUpxbJLCaYqTgYCLjb+252QWAt11gJqZrWfn4OWytF85wiA8hM1EjE1+LHpn6zHVi5uAfBbpeR/TZxCLKf/fY7zZvwDX6PMJTtV1vec5JBycB7H/+ZJ/H23ipGGBzJ/MF70/1EXrHhro+uf8l/WIiY8I8keHB92R5HiRjmpWazTLckxKrhlAcYxHoLTxYDeVwV1y3a+5WgkElG8ki5UI72iV+Ai+s8QbJEC+NyUHfulwT2IWY+sRy9wyEG01nKR0BXeq/hULa4i3QvX3NGQjpPMK+RZ/+fnzPhWaM/1yei2Yj5FLD0Ym3fIwlsyfM/8xU0oU+ASjckljp34/kQlrpfR4pnwcN4v0yR8tAI3IaKEgQ2gxYIWoxr6X6NYFD+RFqF/XxI1gGYA5lvDlbKOhB1aPqCHTwUi4JXQRNopD0DMh5b+RfQiz/auuqux6lNuFv8KZ9l3OathbMNBMZubYmpsUkUG5P9qNnbcNWefpyEKy/JDl8TdJyuWzFjIvfatLqdJXqrPDM+XzUdj48ABHL7ItIZq4z98UlT7LFeJ4qNGzciaV29K5za/AaPAZ1i6UWNOSzIHXqqT6CIsqr9ieE+OloHrJU1ZvhQJztsBkYxIWkHL1N15X/898Co9HWzYhkIjApdUbQAHzk/SsxlzzX/lnP8jwAWVmfiGaU7Id0nYL+l6xjaOCI0PMDqW8/ctdUNRZiGZsCVV9baLe15l0ZdUu+ezQDWYNY2LVVIi2E43oFnDXM8croq3bRNhuBwQy+S/4rl5NIixlz/s9z8069gQuIUa3XgvUMDnAEhG7wIDtGh+4IUBPveGoaKWX0xNg26eQ0Ni01dKcWZRFNbd6C7dvwjDvtXWyteKZ1AJBFYYdQC0OHJdBUsIFbWkHyPbADvBEArQhr3CXcoh4Ej2JxJyKdyasW
 kqYfLHdC
 szX/i0A+2BdSCN0+oA3ii0DyALwJPlUaWJvd8afAhOWmdjnKo50nah8nC/vOqLYdtr5ixgKUg+TqfLfQxIUkfh94Asl5KtWn0b2err9vlsOWtQpDykHXvrzGRxXxvxDYb99MGxQYSSq/5rxx9G1F01yAlk9mlFcTVBTimC4OrPlm2fgIj9ghXTL3G5g6aeoSGE+QnxioiRTNkE2MwWzbUjEpdaSMdD0jRnHXPtUYrKaOvoS1KCUIoEsDcqdrbJObLH+YoOQq7EvrM+qENsRCLVG9QCx5sd0YjY4J7+wXDNusWF46wmHp0FA81MsRTx5hYLgYqqU0vQyzHglB2ZlP7U8ymrnBEQDbk2TTWFXyMgTBsu4d7ee1XUsZdJ+NJFoQK+kIBSqGiPT/sMqK86eN0l3IJlVZVvvk+OgXaVKz8NURN0LO768rrVGpAHnYNLdElA4cnnBHxxF9VqdvXXPT/OmaGS6Et1utJdUCrhnTlvxueL2G/BsNYh2gkUjhCl9Bu4L3H2zGlzV5s5PZxbJ/gypo9owt0XS8sPhMoygndfzBItELvU5NJHDOm9A1JnJeo15jz61KJK7WmdfV67cp5xhxgS4PpSdZOvZdSGU38zSE+uI21hRC8808RIcXzv+xQKN7XaDLpoBSq24KlgKRVr/AW2bNmpGdq14l/uHNiQfPo760CtUxSnpt0ALDpw7m5p7WBIfBdGOCHp1YVwyKWHhCCYetCrUO9PhTR+HkRqyhvffLbUPvHO+ki/UtGa4R2pvfgoiiDM4dU9w5MB4+Z8NiaiaCB9Y5+nE1D2uGG9bQ4C7eOiFN7F8cSGrLkTARXmwukFy6QH/SVkwasLpao6ZtEu9U4QHcsvGEyMIo9If7HplqHBVxgMW5gTTfMcKvahvtZhLNaA/qCNazItjP222nLMe0dyAhzJPst
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 23, 2026 at 06:53:34PM +0800, Qinyun Tan wrote:
> With kmem accounting disabled (cgroup.memory=nokmem), memcg reclaim
> never invokes the zswap shrinker: a cgroup under memory pressure does
> not write back its own zswapped pages to make room; they are only
> written back by global reclaim or once the global pool limit kicks in.
> 
> The zswap shrinker is registered memcg-aware but without
> SHRINKER_NONSLAB, so under nokmem it is treated as a slab shrinker:
> before commit 03375203e1da ("mm: do not allocate shrinker info with
> cgroup.memory=nokmem") it was skipped by the !memcg_kmem_online()
> check in shrink_slab_memcg(); since that commit it is demoted to
> non-memcg-aware at registration.  But the zswap shrinker is not a slab
> shrinker: it tracks zswap entries and resolves the owning memcg from
> the folio's objcg, independent of kmem accounting.
> 
> This was noticed by Michal during review of the patch "mm/list_lru:
> don't copy stale shrinker id from non-memcg-aware shrinkers".
> 
> Mark it SHRINKER_NONSLAB so it keeps its memcg awareness and runs
> under memcg reclaim with nokmem.
> 
> Link: https://lore.kernel.org/lkml/697713c4-0857-485b-aba7-c74f37a3c8b4@linux.alibaba.com/
> Fixes: b5ba474f3f51 ("zswap: shrink zswap pool based on memory pressure")
> Suggested-by: Michal Koutný <mkoutny@suse.com>
> Signed-off-by: Qinyun Tan <qinyuntan@linux.alibaba.com>
> Acked-by: Usama Arif <usama.arif@linux.dev>
> Acked-by: Nhat Pham <nphamcs@gmail.com>
> Acked-by: Yosry Ahmed <yosry@kernel.org>
> Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>

This also fixes

https://sashiko.dev/#/bug/linux-9e938a12-299b-45b6-bc3f-dfab34a0132a

Would you mind adding this to the changelog as well as

Fixes: 03375203e1da ("mm: do not allocate shrinker info with cgroup.memory=nokmem")

please?

