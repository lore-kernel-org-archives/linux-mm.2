Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 703FA606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 17:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rnynx24J
Received: by kanga.kvack.org (Postfix)
	id 731336B00EF; Sat, 12 Dec 2026 12:20:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E18A6B05B1; Sat, 12 Dec 2026 12:20:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F8126B05B2; Sat, 12 Dec 2026 12:20:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 40A086B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 12:20:33 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C374740CF2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 17:20:32 +0000 (UTC)
X-FDA: 85535995104.30.CC34BB9
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf28.hostedemail.com (Postfix) with ESMTP id D76F7C0005
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 17:20:30 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=rnynx24J;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797096031;
	b=5UIbkR8rHKDKbCVwkFwlJz6HiqrUTj9k4Sd21UvHlaUKlMiGyzY2e2Y4Z/87r8L0Rnqa8K
	tncohZRJZB92IAGwNzNOf1VJay2Gly1Vt+OMDGeLyhzdA1nyU3+UTeHRA0hM96cBfWn2lk
	JmOzoMDe2tAO3NxOydBYxqHbGAqMHC8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797096031;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=Ai/LXj6g35aBscMxCSuUTLtqjOT2bdPVYTaMyXjrEoKq1HJHl1o1OeJ3Oc9wR9IpWLImU/
	9ViBnwR14Dr/3doRoSsqz2amkw+i7trZ4EjOv6JXzUb/AXYgxn9uvqXopgSE5xZVSREZUL
	p+G6tOzGbNLxop6oQ/CVKPvMdAdDReI=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=rnynx24J;
	spf=pass (imf28.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.42 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc36889656so3251325e9.0
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 09:20:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797096029; x=1797700829; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=rnynx24Ju/0CHfoNiTqhAyqgtYohZ/hOIJmaz0xW5HSvchPXi+DRUckf4TDZyyDsri
         OGIKJTsv1Rz3nfUx/KoG6oW1U90VlppkeLPk9hdz3p/OYZprhMCiAVy765X/GvJbQnbW
         mu9jad4LCMyN/gu4q6eco5fmD6JVN2xYqtm70=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797096029; x=1797700829;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=jisXUMylEkYrNsNIWPGRuMhpNJ0IrPm4CcV7gvLsOP8u+31O+Xo2d1ubUv3nf/GO4w
         NAsvV5q1h29g1gNDNF+5RMgxcJzBk6TRHgvviPaJfe7cqnSIVzOJnIVPteq0XPq9VZfn
         5N2ZL7XA+YSIuEHYI6n1A2O3aQjfE1n0wsLcDkwmoBGi2kIFCswDzM0RWBtbaQGrETtP
         X3bGBYhyTo3L/dfRAXn3kdp1d78aufi06WSt7XvZhYcOYbDdm8Ko3viEnQaQih5En6Wc
         PGX8xYheSMFoFNIyBnaDteg4v+ovOpldTfJbIKvO7NM/K7nl6vkaGSxHwZA21WkCyrMy
         s5kA==
X-Forwarded-Encrypted: i=1; AL+hErHZl7iR8aOkkDCnjrCnAgzg1zUUg9gxGd2L9PfDvXSGH1VduFt8M88jcRSHVQbiwZLS2VyIE65wfA==@kvack.org
X-Gm-Message-State: APuU4Z8phpMdasfWikgxXeDVrE1fYQjF0ZySORmQUfoVBMalhWFBvfDI
	tjrEwpRF7RhABezkq32meX/gYty7nKOhzdbIw62jDmeRnio7NPkqVZ9yEhwa8B6qBIk=
X-Gm-Gg: AZFdTZd2gJO/KHZq2nxdXXfnJ98ldjSf93JpiTxLP8df0r7ebffz5P3iqjL6r1LSljM
	SMvGqT5tFf8bgh0u+1qSciAl+jwNzVuznWNL3vOyVHGZeatXVVlY7v4MjP8J3Ep99qmnSMtYpvg
	NXQFMLw8TdAmwxkhPRA4Xaof1YN48HgXDLoZ719rktIXLH0/mbd3vkBMXsBBU+iwYrSrzKwW4nn
	MtFwoN+oCXxn0ORWA08CSdQtu26hZLRdV20/Q2uM1JlhtnNaxq+5ACvOBadWxrYYwvKMJThoyXB
	61l1XLUlWyfdVo4JVv34pW+gAYs2WWL59KVRSHj+E6EUPQibAOI0/DdYzlCetUcfOwv6Lhdpe9V
	wAusI0cE9eMZw9amhVGYWVlmTWd7cT8YAkOUwxwwKWi7JiSXDx0psnFNS9WHH1MU597CoVJzyjy
	iU8NYlvT02jZWqLcXA/54BiI7JO4T/gZHCdbD/zlIucbosyInSbc0KMVwHfaLEImvrtCky2vwkP
	OhD1aLdvVLTP3UAXjA7rpZU7xE2L8dOUcx3FuhTAr5REJihdOvWJn8i845OfDtSSovh+Jr1XNeI
	GPG80JgpnWhQzipdVZCJHFUxC9eM5X8iOIZdUsn9/T/f7h2XL9QW2qKiSpyZCtI1SPCwSp3Urp0
	UhsXNAya7lXlqjbjnH9FgpZ6r8e3narMFYPnwpufcVEQI/dmoPiqWloGAYV36A+9O+QL3Q22zru
	xrOlfwWgqnxpHe6Yi3dOcc+CSRebM2Mvp37pu4fB6RIBFKDlirIKuFAQNq
X-Received: by 2002:a05:600c:620c:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bc368bd1b1mr25723735e9.22.1797096028946;
        Sat, 12 Dec 2026 09:20:28 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469c03sm204752645e9.5.2026.12.12.09.20.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:20:28 -0800 (PST)
Date: Sat, 12 Dec 2026 18:20:26 +0100
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: rppt@kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 kexec@lists.infradead.org, pratyush@kernel.org, liveupdate@lists.linux.dev
Subject: Re: [PATCH] MAINTAINERS: update mailing list for live update
In-Reply-To: <20261211042352.276765-1-tatashin@kernel.org>
References: <20261211042352.276765-1-tatashin@kernel.org>
Message-ID: <ax2CWh_p9ugz4IlA@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: D76F7C0005
X-Rspam-User:
X-Stat-Signature: hq8byuqy8eud54395ae4b1kz9kzwiqt1
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797096030-14216
X-HE-Meta: U2FsdGVkX1/JzqKp6X579PZbPnMMCxeUNFAbjagg1KhfNUnzSnrZk0PSz9xuKtzE0sN0FvPJ171gcI7EJt+lDP9lavcMlgudrpQQpPUdEF/s0J7UJlGmlfi7yRovtj6VQwyDV7V1daGoUKAmC2/r865DEj8G20fFJ49GDC0/SneMZcknF+CPhh/whSBoSS6zMNpPZozf4rENMcNzN6wi6pD295g7YLtkinl/fyKxy+ZIhvHF3oL/g/jdxPFSk+s7Q3Oje0dbRTZsPgIM7GfzXdonfXxqCJ32PIXJ8jKDD/3oKTAClL6iNsccejsZlsrJ0ne2fzvrGwxyddJamiPi1mVWg7EYDkePPbfhqc9b/4YqrT3Z6Fo9opm+EhrmphKjPQvrJ79+P2fLZ5JRHvnHE3Z+DGYjVgSwodznCjt9ysjxGQDAXryN7OZUHp/yFbfeo+a1iMRjYeYhwIsDhzWLq30Jigz5CxkMc048kYVNKrEwbrW3z2lBV8aew0yPq+rxOO/tXeV//9NkkM7ObqNKtvftEhhnOuChjjtubVUBXXmY9fNu9mogvZKoRYt/AQBQ7UGwiB3/P+67mlRPi8M9YOJyETk02oOiAcB+JuKbRU7muSU+ZasEaNalYyqsz+wYLNINyc4dY2Fzkl3lFpr/eGe44QflqpiN+k0JjVpCXQHSyO8YPos5KvrBv0SJctbZ4yY8iBlyF+gpveUouHSa92rCEA4CLj/D6MaPR62FimwKXRJ2ysLsTjiT4xwvB8WnK8+tc2t3E7v/xfxEigHrCtnzd8ONI/7RzXQQRxjG1g+DdkijT5se6PUmf2BfjFpXH4tO1YFjDtCdYV7gL7o/KabghcvCeoIJ1FQv9JbbsGO+gjJm0m7T3TLRmcI4tXs3lnOyZGFN7oL2Swl7jkR0WxhLcOaKiRCG6U8AhyNaAt/bIuZPKKbskCsSeWBVigtMNZH/c2auTc0T30i9kEp
 KATqij0X
 g3+7jpIHRkCzgeUNYmNmr4AWhgveO6GQ3JXz+gbGJY4oWR6w4cM5kr7gkr56TKSfmG1y3UqE+uB56AN+e+OJKe0vdm85Rs4bFsHsPuntwPRwRo2Rw5UWu+XZyYHgTEbftFF/ONjOZJNXFwj3i9h3Lgaai6L5u8g7ItF/UI6faw3580EiIascRvih4it2424ysQyL1MIKyPzk0W9epmOqAN/baRjw7bfWmzg8TI+Lop/3lSMk/aWuojl0UafPalDVj8M2MixzCWziQTl4iX9c2W2px4tRBdOccqX1Upx62Y9kryxupz770gZj4PKjRsjh6wJ+2TLYMJsmYySUhk3rdEHfowlxmTsQbhmyN21+suMkoMKqzAHJKwKcsHFZseGcXkHRnXAEEBA748Ukb3jXwiPGBtfQoro2Avq7nr36fbTfBKEVLip4ZXvPW/dez6LMleOijVIso38Fz8PNinLcMmKKgKRXxcmMSsm84WlOJND5IJGBw/Qko8sEXJN/GsX5GLedV35bo9Xi/bySmaT+GEKRc+PE9tNjHgAy2/evPROSNv1GuokhNBflUHv1DR1G8Xsyq/rSp9VGhtaqAT80emHfdN8rwztExXnEnjrWPMADFrBoE6kubrVju6RY+mKT2yS5f974S162rHlCgZgxAPIPBxf9KyJc0BjcEyZCRLXxI28W/3Iuc8Gx714w/dLyP/ncgrfJQGtHkZh5lNjYDFK4qrxzyPLdrINcYE9WBpy3SUMv+r8Ioy8Te4usSa4nCNzgWiuA/Kb3W2u4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Chris Down <chris@chrisdown.name>

