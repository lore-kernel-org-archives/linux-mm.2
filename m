Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DABD8606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 05:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=iQ3YnKdt
Received: by kanga.kvack.org (Postfix)
	id AC6FB6B05B7; Fri, 11 Dec 2026 00:22:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA3CF6B05B8; Fri, 11 Dec 2026 00:22:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B3FF6B05B9; Fri, 11 Dec 2026 00:22:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 622406B05B7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:22:42 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CCC1480959
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:22:41 +0000 (UTC)
X-FDA: 85530557322.21.4620D89
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	by imf25.hostedemail.com (Postfix) with ESMTP id 035A4A000B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 05:22:39 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=iQ3YnKdt;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf25.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.169 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796966560;
	b=OdOH8TBDehKw9sVSPsgqZqSRskS+o55rC8xsAFwByIViTD091HiwjhlGOxF4wUBSjx8pwe
	rrIuA7w+fy+btTKDCsHXOVH1HktetsmAu4lk8YVOcdVC5WByBaLjz6I3PIkgg4nNJ1q4+j
	QG1hT1W+8BUaJZjQfQW6Pwo78tx2T+M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796966560;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lku2NV491hD0ac93EsqqeUSOPZ8VHF0w0+rKgMfc9Ek=;
	b=CUVnii0BE22LyflYRec7PQe9DaZpZGlbmfKsjEZres2TrdFhSsH5R38mq7PUiEsqlfM/np
	JLcQz4jfge7Rz2SQX5CZ0GzM1v1DCsxvV308wxNo42Bu8fZKa6M/pXdX3sSKUwmd9t7fS2
	ZmQQmv8vTM5hxypKoCLYY3m08r1iPmo=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=iQ3YnKdt;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf25.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.169 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b5f67966adso4504187b3.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796966559; x=1797571359; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lku2NV491hD0ac93EsqqeUSOPZ8VHF0w0+rKgMfc9Ek=;
        b=iQ3YnKdtpiIoK48dzW134tQr2Kg9tSHTKhGAX3odHoaim0TJvxExlBleCs1U3Gcwqp
         tjU+QUQ/gdGTKoCUr/tUo94WZRrchU4IniOTYHNs3D3ApPvNGgNS5wMUMe3KitoMbsoW
         YxhfqZE4ClMF9qwlv11s8zxRQSJh9zGSOXB9o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966559; x=1797571359;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lku2NV491hD0ac93EsqqeUSOPZ8VHF0w0+rKgMfc9Ek=;
        b=07WXy9sFytmrTYlFPn45w34SGsBnTHowOfPjAyH7OYnV9Jcr+Zl947a0WeOPtspszw
         3HYHseRzoJdwwDccn7D3mjVRmWTRCYAruxtQqg4wAxFacW4vBArVeVA7CRD9K49bKzYq
         p6yNOz3XhSpuvnJk6l7UGCYYtNuqYDTEzlPY2zIr0bF0phqa+6I42XzlGL+xm9/uwk2+
         tWCbszmSuws9NmZ1HIEmnAkqlYJbFNqLeleDzElOw+ZlncUDhQGGikrY3QLDNSYHRWtp
         OBtaFvNFRxDwEsUxMkxsaSjJTrVc14smwPwNSWmNH/5m+vk73YovSVJ6l2nwVQMgEkNZ
         w8Fg==
X-Forwarded-Encrypted: i=1; AL+hErHIqbmu9mUwqqHmVTfmaeW7DHrZ3T0HD4OcIjviurP/f4wTg6/3IlQZrINbtRVor0IJyIrrwoq6+Q==@kvack.org
X-Gm-Message-State: APuU4Z8tbwScvo3tT4XBkYTuSI4wy0jkhFllNcauCGyWjKvjix6olUKr
	lP0O+NlWaHvT4wLGs3qiXVVAJw2/ZkgvdWhGfKa2gh4ShNOJkWHJivcTFqZYv6LPNDc=
X-Gm-Gg: AZFdTZdSUEtwC0u3fJhVvgaNAZLfP9Isr3IhSpZ+GX34oyFCRWMFboXTbVHMZ7VLVJ7
	jdFs4PKoApTeJWwh9DjTnMUxAlHD/AwOV7FHG+bFI1p4MOs2bf/Jqj6clFdOLAtIjZKBsgJKiGA
	myrEkYQe1wUZ6D1FlqS7bUVfNYmxyZjLZO2nkxrZJFMRxLxGVWlf30ii3NeMCJ35Z0/oXQkPosp
	udZSwPtkFfPkQKOapVlkRnnlML+Y2zWEioeDLtRDsYaFUl6lzoBou8tcBJt8b71JWN683y8uQ8X
	Q1olQOZT50cSPuvIlhfu63BCgiGusTMRXOdcwWcYd7AYwndk9YOCAovTT31VxnQeSEjsy7vFaox
	jHjwMTeVjNt8+jd5hl5zAhng9wkntI6jvrXsFgF8Dej3aVwmyq6o1E1RkW6S9RgYuutTZO8dPnz
	ag/3I/bROGFzKuwlbv9spmFuru9va569jmVdZbZssN36497/e31AW5O6xDYQjLpSXUYuzGw6M0Y
	zi8o8sKxMc/y1K0Q1sxmQRt9G1o6kK6KXXUoq8VoAE1FuBYFmqJSovgCt+EOpPcsdpCa14+2NPa
	ORRHz3LUWSqNccjfz7EAZDJH7K51KLPmWPqblkyQAmavYdojNkFWYDsbmwZ01JMcYnFo5n89vVd
	8fEHBY050zT7rko4WJz7iDRLuFllcad0FB1l2DEJ0GKmfQDnisfCs+EKOtXlh2uvMwrHTIrIb0g
	7fF2WmeteeCy5eSwIQXBtvTEXKHQ/Wvhq9MtEVU2sqjX8bev3Qc8jH+XuJZ0VV1nE7sZ7vv+L7f
	F2nL5AYYOgxgsCmnP4=
X-Received: by 2002:a05:690c:e28d:20b0:8b4:b5e4:e776 with SMTP id 00721157ae682-8b75eafed5fmr6000957b3.51.1796966559027;
        Thu, 10 Dec 2026 21:22:39 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ea6053csm6206637b3.2.2026.12.10.21.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:22:37 -0800 (PST)
Date: Fri, 11 Dec 2026 00:22:35 -0500
From: Chris Down <chris@chrisdown.name>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
 Shakeel Butt <shakeel.butt@linux.dev>, Michal Hocko <mhocko@kernel.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Kuniyuki Iwashima <kuniyu@google.com>, Harry Yoo <harry@kernel.org>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>,
 Natalie Vock <nat@pixelcluster.dev>, Tejun Heo <tj@kernel.org>,
 Oscar Salvador <osalvador@suse.de>, Balbir Singh <balbirs@nvidia.com>,
 cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v9 RESEND 7/7] mm/memcontrol: restrict memory stock to
 leaf cgroups on v2
In-Reply-To: <20261207141943.3506310-8-joshua.hahnjy@gmail.com>
References: <20261207141943.3506310-1-joshua.hahnjy@gmail.com>
 <20261207141943.3506310-8-joshua.hahnjy@gmail.com>
Message-ID: <axuIm4UC2XZLBcc0@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: u78bw54yp4j5x6edeyq8an374ey8bbye
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 035A4A000B
X-Rspamd-Server: rspam07
X-HE-Tag: 1796966559-412499
X-HE-Meta: U2FsdGVkX18sCP4YWVmKQQ4HDvYujhnPULgST+cMpO5zH96Gy+GWhUYBUaHXykJQO5guPmbCw2+GR8SjlcxEk/sIOYaNJRW1lmV3havoOL6umpiUQyM2jRb3BO70Bh4jF9SVbv9uOOwzp5GLLLt1x3PWDjc/qSNKHgQwRnaNkow9KISJIlU9k6jDDzpO7WdMCJr6L8QvGcY6tB2oCIfjIBWtm41sw1ZmrXMsKSO93OozFGSGci4MU+l4XSbm/D+5m0FAdhM1u3dD81BA7vrCg8C7qM5JWXTwUC6gW8y8yGDuDMWEdgNM17rOwr+eNYD1bhvjhpu5xE7Xv/h5k+DiwLpIk8CLqWTJURcds0UnzarbrKHT2+JuAHnQVmJlmpv3UhNF11RDQ7Kqs2LbCUetgoQn6jqPCsjpcIq+SgDNxZzXdDhnMk7hQKfY/OvAbeinOu70MjrVgAVARfMPWO9aZgar7Sy03G0ka0FRcNIulybz4zEwkfL5WO6exGQf11XgEDJsF8+t0nH3tIL8FdwyL3VcyYXkcZMD4m41mibR4MwnKzvx6u87JrbirMltN1IRMFYvIYDrC8BGqoQopRpkbPxZD5xpBNfNNqr++5uu6t+ZOM0lPIarHNySnZf+lJuj5CYKbyMvZChst8IOGINO/313LQBBnDCxvYg0kFxIx+ELhvxzNVU64/1yJYWl63JDF4Mn/cuIU03CI6KMdvnISIYIo+euC0fV6zd3jsMuLMOZ+m2AgdzfP/jkqpwttS0Hm10Nl6jy+QWKKtZdkrA1gnGNM45oyzoqTVOUPsLR84QQJHIp2Bz/I+BUjtsFRgSr8Js+/hktm2VoqrZFtZPK0pOMEf6NXXnMDln5+rt5vBHhP1Vv4JuMNMnrHnqRk+NYIHxXXJEF3xdl1J0CsML97nT4yPFQqq321We4Kg4H6LsOso9vrs9uHGqNWAvrzGdsjwX+bkcoIvQtOTuUnmc
 M47ZAws5
 5w+0DoCbVLUb5xTbWZ4Dn7oTOk2KhmOID7lHeOfZj03cwWwssHZaPUI/Z3+DfM24qnrzclQUQbENG0v/WuIxj1uOeAy1ts9hogNvorUCvkxXgOm33hWGA+e6hvR6rFLP8pJhpvHP1L5BgcPa24lAf9f/Dhk81PzsILheoAiIgMmoBlgT1tp1Wgehxplz6TX5IGtLoI1+8Bge86TgeawOpIaKZ30svgBc4JrPwZFxoTMM7V0rzgelgh4++WA+fAjNWPRWih5DLG3H+dL9xBH4XieJ0+SRcj75lgO7V0P9ns4KRD/gumlo8CT/IZSpC+1G01BU4rFzoa1zkoOee4KZg8CD3d7IY3fQbFN+8wrWOsJe29B+vMHveZc8D9Rkxr0yujqYenRC2Q6ZzeoJ6X1fIlXmwxTIZT2FU3UzCqj2QEr3++78Gx2ErFvRyzYBoCt6hhuSqXDzRqNrOCKj8z/shrGnqxwUnNqRD9Q4zeLBvrjYnbsOQZv8v+yaBr3zNIWmmCHJgZa5zcqs9hR72kwxHkAgAOZHu93lkxGwd3JMaQcsbHtV0zuknTRut+PySW4t2nmx99wpsfK+Im7oOc/VWWd2DlE6i4SaAE+1PfdAdiuG//l6WaCYGSnKLYjtdpRF49xBEV24BM43LElLqih8jP3DpIj+J72lwKEXs4KHZO617kgxsUef4NHiZS5s427Q2C+XWe6HUJY6siQaq4EuliCN/C3p5/Wo+hPuWCB4F4iNsnVKHsLy9iW8rGhFm+96gFlfoeNNHTvhgwlyFnmPEdpImD38XnWf+8s+mfh+h8IIvopGDsnSjK6UMKw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Joshua,

Thanks, this looks cracking. I tested the semantics under KASAN and lockdep
and all looks good.

As such feel free to add:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Thanks!

Chris

