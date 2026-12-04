Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A4954606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 17:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEiKdYJA
Received: by kanga.kvack.org (Postfix)
	id CD4326B05BC; Fri,  4 Dec 2026 12:33:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CABF16B05BD; Fri,  4 Dec 2026 12:33:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B9A636B05BE; Fri,  4 Dec 2026 12:33:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 53BF46B05BC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:33:21 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id E6481A055C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:33:20 +0000 (UTC)
X-FDA: 85506996960.02.7282437
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf24.hostedemail.com (Postfix) with ESMTP id 1DC5F18000E
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:33:18 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eEiKdYJA;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of devnexen@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=devnexen@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796405599;
	b=Tmk17Gv0Q9m4WTNCm/m3MKcyty4sgsFGbpVgPlumddf7SIVxmZBHITa1qxEWZXrhbsfKY9
	RdtNkeLQcld2mgvXQcXAunfbNfQKRC/wEJK6/0esPExaPk2Pi7X9C2s58EmoNx7jJh50L7
	gCIKImR2JRGRrwuHEzC/yCpfX1m5RGc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796405599;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jQCZrXRhKJZr4DOFroL58V1vdV83lzoq9kpenPxOvfw=;
	b=XZmiey6jTDYRYIEtZUjhJfF+Ckrn1vCsmyaEIhBLo3e3zmgvLxnv1t+sb4OMl5u83wKGl5
	6qK9/k8LZWZmICpcLDuU/rkfiKk7TFYEPU+jBajmAnPGQmXYB++AqVZiPFc74XFYTWmDw/
	AA167u8/hWBKlNjNVMV5zNMzEMlyw4U=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eEiKdYJA;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf24.hostedemail.com: domain of devnexen@gmail.com designates 209.85.128.50 as permitted sender) smtp.mailfrom=devnexen@gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso11079025e9.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 09:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405598; x=1797010398; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQCZrXRhKJZr4DOFroL58V1vdV83lzoq9kpenPxOvfw=;
        b=eEiKdYJAcfwNNqBOH25czpPWbhJ8f599lBJYqpg/9bwjsmxgDLbaTZ8sDFyHXt8Ev2
         NvPEtRxvKjkrA4zlL3UzS8MHAl7rtA3deywBXyFdd8nTXIDhR+PgV4h5KfYLIhhQPebr
         /PfwcP7emFjMfJtB5YyhiSN2L3yRzCC0BrzDWwf43YdxTq+KzqX6Mqi78nIWt9jfT0N7
         AOR3BAS0wWbJDTCqSemQ7/Y1Dyiup31/EkXQpopu9VnzquFNomFoAAfy3qUMSOJRIh5m
         uC7gOelBtEhuWv7eijjGrSD7DREcv4EA+rSa/FTT676/sGjGr35qT6B18T6KdgWWR4kc
         syUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405598; x=1797010398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQCZrXRhKJZr4DOFroL58V1vdV83lzoq9kpenPxOvfw=;
        b=GcDN7SWrndFKx7+1RInCpqYcm/o/OujL1WM59t1vvWDdLyj40ibdRVpxTDobrxrCct
         t5WTCr2Ios9ZOiocqjh8iumDlmpfSDfF5Jc621MTtNo9V/zZs/BEhy0MGnRKufQr1snL
         uz/HeVyw7o/YE90mhIkkb4+6zwEx4pq+uzf8QT8L3zm8Jn5CdZJedaG90DeKsuMIiGCN
         LKNWrKEOa1gprVyL/Bpv3Ei4ubItui7nvE24TkklwJSCN3Ix2iDATNtFD28aBXkSadE1
         Jq1w7LEOa/EX67rEPxThOg6nhXCykQ79qUOBiV0NaGu2RTyN2zhQk3KQwGY0DeuFa4Lp
         GXSQ==
X-Forwarded-Encrypted: i=1; AL+hErGVNNLkTshu7VnH2W1uqxsy/b8Q4gMzGAtxhNX6vNuk9a1yu/NFzNpu++TlOzr+rCzSM+WbFbmMqQ==@kvack.org
X-Gm-Message-State: APuU4Z/EBzGFVV9PQCamHZuQurcoAbwVlDk1Y2vF/RMUp+eXmvq4d/nJ
	klHRNdgIL/4h562dQ6uGFnfijF8OnwUTO2teyySXIojEr3lRFUkC3dV/
X-Gm-Gg: AZFdTZc+czJJnLnR9d26Co3hcqpBtyr3rIFrHb6BhauR2mc0Pjdndgs2mB9AoUw39FX
	I6x1QAuB6+7ihi80ClNZYgjSakHZNDUKINA9KcIOrdwThkPV+Xmfe4WjCsschTuY17PNW3EGHNP
	3YIMKZ4l5Ps1Z3uXL1HUtvXv9HKDyz/oAD0OeFOZXUC3zndmcht0xpphcc6g6CpX5gSMJSptcwL
	BsCYQvJRV1LF6/QQEg3INx/eHcBKXXTytSjLLRpBDr1vUfWTrtI2FpGNubSL9zZphUNoAhG49Xr
	26gGX0yBwDBzdArGpsvNoTNA3TFC1o7y+a1D47O7vo8hskFPYjAojeIUVk9Ub/xS6T3o/ZnGWqA
	q3LY8lTgqdgY5NCooZC/L7l4AXdSxknchRMj3K3+yWU6iJ8WVdD2mi4309JCEwn9rfvo28L67BO
	eCWpCOQchDob6VfGj3J1zg2iMWme/Vd7SZH3p2IQKWfqfaDT0/+QF+iqAprqzp4z6hDtXMgRHFr
	xW5yDgCrbONQmlsR5Vk3mdGWamRrdwZ34TJOrDimGHZYK7O/cjurdXRhnNC0peZhHZdmTah5WsQ
	qihHdB/3gJ3k4eM7fzF7ZrHFv6Ga6arvqS+BEssRlz0DmFTI+X3aaOoqgtMsIhizjF1smmo5Tvc
	4A8dGnMfmeqp+xRY=
X-Received: by 2002:a05:600c:a48:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bbeb8f8306mr53574805e9.34.1796405597305;
        Fri, 04 Dec 2026 09:33:17 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d168a63852sm6404830f8f.0.2026.12.04.09.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:33:16 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: david@kernel.org
Cc: muchun.song@linux.dev,
	osalvador@kernel.org,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 22/35] mm/hugetlb: serialize private faults with truncation
Date: Fri,  4 Dec 2026 17:33:14 +0000
Message-ID: <20261204173314.142518-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203-hugetlb_fixes_2-v2-22-9bbeabb555d2@kernel.org>
References: <20261203-hugetlb_fixes_2-v2-22-9bbeabb555d2@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: bnaozkhdce7xtdnzs7ienn3c5fazhjgm
X-Rspamd-Queue-Id: 1DC5F18000E
X-HE-Tag: 1796405598-762611
X-HE-Meta: U2FsdGVkX1/DhKwS0oIkRySO0NU1iRYVkxfHaYf94itwKknmOCYs3mLOyPEWkQ2MyrIvdy5CiuqI47vK3x7xirJVGsm+eGubHruCVycz0Mhm5WxghIIBrpNdW8ee2TFn486sleYb2/eqXwYsUEq0uErA+qeM3r6NG6+W1ZEkDU/0r/kpNHYQ+bUP9pR27pF16Ibej42+SWSNawY0RAcKZoFETBgqgGuEjpmN6hIfeBXRoYx1YHsb9MHzoftVXdLl8AGtV/Gh01yjf+sBjYVms1IFAdPKUiKiueQ+mLYZxUbvux7pujerCTmR3R9SZ4KwuGyeCeY1vFYWWN5x9K6RsLe7MNX4kdpLjccWXYS4W9Ubj302j3bRrDpNq+rBqymbEZzGWclUeOvFyNteBnkm8A1sZ9+lRL3oQBRGcOtGFVj2tLSdq/OT0kxvv6T6OGm2Gt1M5ST3MpXtxvTy7n+IZgusABuWbSDT+K+eIuy86NzNPolZzwZy80Vpfqjca2TjNCtS+oOA43Qv5rx2Kc70ktXQTKu63Oingfwe7ztjmtlKqKBtiiUU5/myKq3+FE7RQIwB8E4KHwh82f6PVBK5HTmfGs3cablK7EcG18fmCraags29H69QJYt0SoThwLzz3VAk1n8wvUi18vuwpikqWCXcHQFlcHkrtthcMCt954XXP4qrKVCROuWXWREb3jdU7qwPS6dwdxW/IFC8vyInxM6npwXjljZkUMdP5fvL4eBJ2PFNiT0tH6yYVyEHinuRHzOoq19JA5MXZgS4Ui++rou0thosstvZMDp4lDsFD8tO6xBrKQbzYoiKURtj+t84Tt5W8MhEkjNE8OrKGKjIdfjEtQjyPEzLi5Ln/FHTDOrhzsnRqMJHJ3ViiBuH7KAwz5lFXsFdSUyXW6UFlnusUWTk6E2+izWO4MHtAtD0jqimUUlT+z1XV3Vxs6YlLmvlJGVe64rTqbO9m0+kWc2
 FeIehXIz
 ej7jcr3GdT+mLy22T+Bzs882DOR+x0J0ZYtiB+TB0XGVPeADfatAe5fgJkQteNngFgVrMy/Dp6X9EYRVdTH6qMRiunlKPcJymh4nK9XOSKY6NLxsslJc1EmYcWhYRaf38x3CajdQAR1ExQSIsAYJk7wgqAYRR1l50OJIKj2jdOat+rNE5xrvROTN+fnOUvnMLcrJ90RsuCQayQwvtX0vlOOlWnE3U+5SJzg/tn3SbpxV7lJ/pyaZreXgsBsZp0EghSRPqJQPxHZKHaKdfKKg4KYTrmwsh1x27Ar6PO6LlfKwsq024d4SQ8nNEnM+rVJslA6yFq/7W0ue4CJ9klcyRAwTYrHffuCmjphbKKurvaAOAI28hMvAvyD0fu/JE7iRYiYypMpsRuBTQkUGhWO41Li3vHIOGCcqrb393plqyBavK/sqm8ZHe/xkxGg2ye8FqroPNNLuTAJqinEL1YVI7V/7YXKJ2Lg+067ME5Ecq7qXwphoc/n7ri+euZf1H9o2sYVIhGMTVILIwEb/jZyPOixEBuLyMKOay5NB65gd5c8O/8rGB19skXttVjNJS1rQgOjl9Whik0fZHMd/olgLCoz70/Ij+8hJZWDZU
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

What about the case where a page cache folio already exists? For a write
fault in a MAP_PRIVATE VMA, hugetlb_no_page() maps it and calls
hugetlb_wp() without the invalidate lock or an EOF recheck. If truncation
runs after the lookup, the folio is found unmapped afterwards and the anon
copy stays mapped beyond EOF.

Taking the invalidate lock before filemap_lock_hugetlb_folio() for private
mappings would cover it, what do you think?

Cheers

