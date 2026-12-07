Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7D85F606A33A
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 03:09:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=k7iRXK2c
Received: by kanga.kvack.org (Postfix)
	id D2EAE6B05B3; Sun,  6 Dec 2026 22:09:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D064D6B05BA; Sun,  6 Dec 2026 22:09:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF4AB6B05BB; Sun,  6 Dec 2026 22:09:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9248C6B05B3
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 22:09:25 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 06BB2C0891
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:09:24 +0000 (UTC)
X-FDA: 85515706290.24.FCD44D5
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	by imf13.hostedemail.com (Postfix) with ESMTP id 1844820004
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 03:09:22 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=k7iRXK2c;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf13.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796612963;
	b=ifwjpj0yY+xZyL58Xtu+ph2y3Uvvipo77RjacycPZShJF8ddvVZGxca40CRUNd3ktoRgbD
	lkaHR85LJ9SDrAjyOIbcUX/sl0smtXDp//hmkbOxUcLm6xflc1R8JnBiBxSPPifsxi0PGU
	R5LW+RYD1K4GVpFmthg/qn6DmOVEFK8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796612963;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ap+MvXGaejsMffsYh8q6dTEpjHnoiRmM6A/4VSxux7w=;
	b=6KWzJ9LXMxFL+gQEMM7g9mw3Hq4tKCD7HBV8lQI1LJqo7uic1zBtg/ly1GFie/KC5Gk7GB
	PmrsyA0Q6sL0Xopdr2lwTyz0CkvUH4hm6Td0YGByQDhtVtW7E85Xrgk6YV9whNJyVSq6JP
	fgylfsCJ74rYJxgWbEB5sZEhAIsLARs=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=k7iRXK2c;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf13.hostedemail.com: domain of chris@chrisdown.name designates 74.125.224.44 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67dc7eb1442so2416732d50.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 19:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612962; x=1797217762; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ap+MvXGaejsMffsYh8q6dTEpjHnoiRmM6A/4VSxux7w=;
        b=k7iRXK2c+lc/M3bi5sodQTCUU9R/dsBfkUklvMaGjXn2/5YnHdfBfLDPy+iT/XmHpo
         2xlAd9BsqNuHcM+ZC3f5Kl+9eYf+groPm+C+6MKDb8oHfL+cROfQ2smDmJet6a5VfSPo
         fVtQlBVEikrwxX7NN4dA4paSV64eO5I9U7Urc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612962; x=1797217762;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ap+MvXGaejsMffsYh8q6dTEpjHnoiRmM6A/4VSxux7w=;
        b=hEDMKugJpihvpAwAqdQ7BVMJbH8nuCJCF8Od/Sr7W1kQWCCIPakIAqv0JsXtvHHo/B
         5mQi6bfhhLEQaz4NH/NOgWfoOlcY2zr49TKU9EXCkh2WKzzDVJ+7SeAzVUcSyXSdwLsA
         oBGXkv4Flj2FXJIE4pcfIspOb0iCOhPsxHcY8QxvqXvRdk9amDC80kfVb4Fw6Ib0CquF
         bR++pZzcT7bwZveqpASp57gQ3vW8lMmSfsfyT2SWHb+1dlrlw8NDSS/DKDCq6cIj5d6F
         FuY4ETiAWyP3nVADVyAPX6Lj3nvXRZWeV13UhiMmiZ0iaehDGAWQL2zxHAOk5MVp0FWZ
         NzQg==
X-Forwarded-Encrypted: i=1; AL+hErGRLNgrM/YK21poK404/BhkzRgHo31zpTJ+ExAmoQXwLLnxKdhPN2KGT+Z4SsflXBLChRq3d9zQ0w==@kvack.org
X-Gm-Message-State: AB4q+uEJ7xH5Lywu+QiUxWiuzEGsvcigXxRONHoHtjB2pUXoKaQAFQJd
	gpTu/7mz1Wld3OBEuzS19mdhGoNZ8IjN+LcABBKZuO1RQwkjvNhEhauXv/JCaHAXM5s=
X-Gm-Gg: AZFdTZfftu7pBuFq1oy9TyLMAgXZa+bm9Cbe4Zo9PKtacggHC24sGxwrDUp6L6NHoVP
	TEA+J62Zc0ycMzYrqr9WSZ1E5jXOC7cHigPHlq2bwL1yHuHGUVP9e/dzAuIIhK4kGuPjBpwpXGV
	Bf55QXd9Mc1kVjCigJ0DUCmsMTDbuTZ7voFtUIvzFZJiJKvJa6vBfo4Z/kM8uSbxcGSF0saM7F0
	p7jxyEMx5hVY4cZgnsHsPn/w9lOv7a8Xr2ehi1v62UyblIvKTgz7jycmg0ue9cIXGkQO5tV81lL
	nv++v9HbakrDX14u+nkQDb+2sM2TR2FcAfyTiszsldZydStXHkGWtJ5YbOJPjcgcNb97BUnTyKV
	cXeWRGHDLbtAHsV6lboYE3m8c8atKpYZOAM/Edquw+dYsC9HCdBfS4C+Zhc/qXCvQdnSHSddUv8
	e85YdUpgDcju8OU5JG9KDZppGITRwbestwc6lk8XWPHM5PQ2JGUvzhs5/9d230VghezW9w3VSEe
	qQq31FsWL8A7o4l9cKAD5JcOpTtM/Zep5ySJ3M3fXJcGix/l3VfH3RAoWmdtFaCzWdWu+weGQcs
	cn9F063u6u5Qu0aeygUU8yAnWEdYKo2oTnZTcY1GXmTX/QXvVaGpp40UWzQhaQuD/b4h7ygdK4h
	iMrPJnTab+HntKh8PLFJUWdnhUU29Hva+NUbt0dAgEm4zULIi4AwUZbdZ8BX5IXaXw1L6fiIp2n
	0TYvKaYvRisHveH04Mg/GLVapnE7y2a6s6gedYpuh1REuQ2xnVeibaet0NrDdcjLsi4u1QjsatG
	l3W011kflucba2sIF/fxSs=
X-Received: by 2002:a05:690e:1181:b0:679:9e0b:dc48 with SMTP id 956f58d0204a3-67f72486d6cmr4965256d50.102.1796612962231;
        Sun, 06 Dec 2026 19:09:22 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08875bsm3973072d50.5.2026.12.06.19.09.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:21 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:19 -0800
Message-ID: <093ab99af0cd962d11d55a003de935ebfefccc36.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 2/6] mm/slab: Enable SLAB_FREELIST_RANDOM by default
To: Vlastimil Babka <vbabka@kernel.org>,
    Harry Yoo <harry@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>,
    Christoph Lameter <cl@gentwo.org>,
    David Rientjes <rientjes@google.com>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Kees Cook <kees@kernel.org>,
    Marco Elver <elver@google.com>,
    GONG Ruiqi <gongruiqi@huaweicloud.com>,
    Jonathan Corbet <corbet@lwn.net>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: ea4fafk3atwmdimnypgi4yguucamcjg8
X-Rspamd-Queue-Id: 1844820004
X-HE-Tag: 1796612962-760418
X-HE-Meta: U2FsdGVkX191k7y1GHibKQP7iLGOxYwmRgyJkIa3sLICQQ12ddPx9ULlDLMeEwq8VDF544SRZqUGwn6hGRBysAuZIbVpuBPi+jVVa19WVFdNPN5HSkzeb9lbvB5VZaZNNnjvU8WSdUr0BvYdCQpvdSQmT1/ZQXsnl8hhF+N0ObQwu2qnIgpsyWo752LTAqX4sZiA0/TLci100GorlYOPU36KfY4g01B/QgCHrGoVCFYinGFMDfGpjngCN+pRIJ8mgPXa5JtnpMd4sjXLQ3KIzu/WGy3jYX0hIYmiWXSrTGROxfdWxUaZi5WplSV8rH9La1mkWYHLT/YC4YQIvHRC541wXLGfM8ZRFAliqmXAnzvMUEQMKrNRmiFnTWoV62stzheE/puZ6YULwuGzKCY2pQuDNkVthp0tT2751qW5mdT0bqRFhssMS+B9CqWXyBfuOZQ+7QotnGFHw5WOpFkK6m1XBrYZ6FKq990AIbDdIEsz13aZIAzQJJw31HJawDAIF1gv3HSnb/3bg2YRmW0MN2a3Tmkq6W685LNYZcxjC2jFl27rgSEX1afdxCVs0uHGLMkYHSSc/R2FZcTHVJA/qZb01c4RUAxlnrTTj8Ti4NgYmScYqXRboSKdflGaCdqweE7rkjgNH9lugYyL6DGAGtbEmro8HHG2MhiY7JFZiw83XObjxdRUd/mljH3ztQHAPyFkZ9Zji0KbQjE0AdHh0bvRQyWI5Hy6J9IdLkH5sCyTDraXCRpFOJnXu/CbGo2RQ3rB736YfGSw60J80HIIhcTzJHtIsRLBMKXiv/Dm9OaWK3Rvt7ajTGqzSUtdQElqjh2sGlliJSJBmAXGIFrDl436pce6t3Z7ebEG7/0f7WRfsJiz3QaQzdL9ShjK2kp/JPC0kRBkx4EsoFSs2Pvjp4GMDx7tP8F/f8Y0yorqUImBFvcnRF+g4WS5dFa89EvOO0deL+X4ysl6rMRblKh
 WqfSSltM
 ZeJVWsDH7UVDrCaTwCGXnzs8FuH5dHfbczq7/qDW5xavrvRJWwhsQ7/dGJgZSYItNQe4tITld0E9l0s8X1RazLn1ItuYJy/YfM6zKel2AYc4iPt07bP1XoelcheSaizlz3nvoLrHrGdFWchWIpZu/dgdX2oKuQrUGXLZ6iqOdsc5aQJ6eumwgspw0862aYDmOUbJfQB7K7Dw8gXFNY3feXgCtmLcMaPAL1yq4Zv9c0C7RncGeCx5ho9lCsD24Q2LwQyWh7imryjYURg2FKPs0YygHsnywCXUc5MYKfutEItHtoP5B7GiIqqmuW5dmEBF9yYRYRbkZ81qM1Sj+4r246pLnVZYfhwLJdUqTilRsuqsDKhIw5dCaJTYDHAL1OHoP8j5hcZgrO1lbgOiPdn2Srbwf9TW3ent6OJ96eR5UW3+0HJ0n8rEPx3m/suKwzyCsijz0JZZyIfgfSrIRsLZXjD6fVZDUvzHQplnQdy3tMa/0XMHPocwT0whqqQwyFMuQmepwcjiDfOvenUcJqJB+MtiwlSJ16HQHo3aCk5NKl0ZvAltyhQI6rtAvLHF+CqOIc4wz7qC4mTW6h/nFJ83JSoZe1SJxiPwKqmKav+k1bqlEFBL5qmoIKB6uqB7gX3zxBVLMibMTL86yEOGe/UKHSJEomp29+qRhLaC5f0/WAlgifih4sNIR+yd7YigvkFIyt7fDrkiSrpEZ99Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SLAB_FREELIST_RANDOM randomises the order in which the objects in a new
slab are handed out. Like SLAB_FREELIST_HARDENED, most distros already
enable it, and its cost is only paid when a new slab is set up.

With it on, the same system level benchmarks didn't change measurably.
Allocating from new slabs does get slower, by up to about 30% per object
in a microbenchmark which does little else.

So let's enable it by default too. SHUFFLE_PAGE_ALLOCATOR defaults to
SLAB_FREELIST_RANDOM && ACPI_NUMA, so it's now built in by default on
those systems, but page shuffling itself stays off unless it's enabled
with page_alloc.shuffle.

As with SLAB_FREELIST_HARDENED, keep it off by default for configs which
set SLUB_TINY.

Suggested-by: Vlastimil Babka <vbabka@kernel.org>
Reviewed-by: Kees Cook <kees@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index c4e62ed40b13..dee16cb0e238 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -201,6 +201,7 @@ config SLAB_MERGE_DEFAULT
 
 config SLAB_FREELIST_RANDOM
 	bool "Randomize slab freelist"
+	default y if !SLUB_TINY
 	help
 	  Randomizes the freelist order used on creating new pages. This
 	  security feature reduces the predictability of the kernel slab
-- 
2.56.1


