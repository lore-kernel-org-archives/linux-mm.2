Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8651D606A680
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 23:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHqaiYLo
Received: by kanga.kvack.org (Postfix)
	id 788BE6B05B0; Tue,  8 Dec 2026 18:10:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 739746B05B1; Tue,  8 Dec 2026 18:10:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 627CE6B05B2; Tue,  8 Dec 2026 18:10:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3A0A06B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 18:10:23 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A97FEA0257
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:10:22 +0000 (UTC)
X-FDA: 85522361484.26.CBA5A9E
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	by imf10.hostedemail.com (Postfix) with ESMTP id D4863C000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:10:20 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=CHqaiYLo;
	spf=pass (imf10.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.222.47 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796771420;
	b=KXbtGUpb+LrO6ITBxW4R/giTW/84O8eDA9YUDitDd1Ddytwr6myDYWZYGLu+26c4JcOgEX
	VDg/7UP3GxlqhPVXyOU+5yCKWlb/0vRm12kIpizY/JWWPrEpTUmXWpz/tMRrxlosqU7q54
	Li3M6Ie/3RQ/DoA/3XiaLlfsPI/DbYw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796771420;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Cv1nHrVx+F2X8WGj3YeJ2eYnF4AtCXvOQyyrcNIBIjw=;
	b=8M6DxpKQVTzyvCXHe0zYFxhSsV3ydn0uGse2lv0FAmZHVqQ7tXDVmVStA+jUEoBF77EWcB
	nAG2/HgfLGXMzXBjyrz7K+C27cPiSZO7E490aiDqxv5cpcCYD2J5yJgklB8WDeqqMnXhJX
	Et1HBDMRdfk6Dt8dIbgf33/lWTGeXMc=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=CHqaiYLo;
	spf=pass (imf10.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.222.47 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-99edbaa94b1so40458241.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 15:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796771420; x=1797376220; darn=kvack.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cv1nHrVx+F2X8WGj3YeJ2eYnF4AtCXvOQyyrcNIBIjw=;
        b=CHqaiYLorQxiUpAwmRCiNW6d7lxGi4isKUWrPEA060Rg9NEEpWoWEpRhdTN0tPMGjT
         15O/ZDaMAWCgSkYu+/YNzLMjxT4ziD1ghvrGlqN4s4IOxebBnpzxeDKagihvUiDoCuhR
         8QXZpN9HI0WgW2QWHtaDRsqvSbDcR/Hx2dfIk/RCxF+47LLG5aYRx+/eD9axJH4xl7ET
         Ma2nS99f+U/LQsEvI6VoBk+SGidzcor3SYzKlB5g1Mp8F0M7bPdoVTxl15xqTZRdHT3a
         m7pOULiuu+Gbm3kAeEFtmG+QdI3ZRF080+5zDx5YtfCODGtcKeOpXJPPYHqBuyGskqOG
         hfRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771420; x=1797376220;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cv1nHrVx+F2X8WGj3YeJ2eYnF4AtCXvOQyyrcNIBIjw=;
        b=cdpHJAoB/dBWQM47gZdU6taZI1834McWlRVK5RRLRrjx8EcrE86soU8Nj1hlcL6dSo
         DZdPkmphevV/WDkfDklTK+b3pLZee7TWHulkuN/8yyFZmfwKgwJ3U10xkJPHCDqNXCGZ
         XLbqDT+WiEcjYYZRS65MDsavpdSy+tIhAhS2+O+dn6nFJDffSeTP17xB+Xf67/LmHvJ/
         M27+Pj+JABPJ6sPfR6YWFlB2/Ws7dbB3EtPTyQSBzMqe/q+KptOUvyw04hlINfQ5kA8i
         RskREp4f9ckIdJitaAGj1xF872zpUSL5JAtNTnakCusjQj4cahnrdizj0j5IDUfnP4c9
         W1Aw==
X-Forwarded-Encrypted: i=1; AL+hErFYU3mC+c71CHC0+HYHKSRL7w+eH9ASY+f6BhnXQrglvwPrDjjos7HE68ZUGXHpWeEo3Cd2/GypNw==@kvack.org
X-Gm-Message-State: AB4q+uG56eXTlLStezNUKfM08iCoWrupSAlVjSw5G+TlOOBpJjMgQiDX
	4vpA/KmWTKxpZgqXm00W2hWjummh/2eVBTO8varR37xXy9sFYeek3DcH
X-Gm-Gg: AZFdTZcIlheYVVPlnAMYLcIoNksE2+5+RkA5/Y5CJtc0DnaT5idbO7N3N0uZus7TWWD
	nMbKWls9kmgo59SXl6FkyNmRdw+bZEIcp0umne48q0qXBgBOCWNi7ldP8g5RBD5C7/3KRrf9411
	tFNPwjoyFdIDxeGCVSr0OltyaMMH2fkhNL+ybc5RIpTPZS1t6zWKEBjrF1Y6PWWlaN3r+xFj1rc
	4PIglzfTR042/7BSPwoTOo8ngetz5Jx7G5VcSclY46YaoQbvW4fWYEprDPLOvD1V1pP1m+3glGP
	/fAeU4TPgbWdneRxD6RdAXJ7ONdVDgIvjhiBpBaI3tB5uf9LY03oqy4JTFzC5hrUND7+mOpc1qr
	EPOLuzD9ROweG85KYvFUzYT/375oIh63TJzCzCY4UPxmkiv9vkOBuKOlqV+A62k+afXbwW5YZgT
	qiydb2fMOyov40she3WSFhRszNKeB5Fpt5ffZCmj4RSh9a0B5HRglhridLKl6BjncGul/3dYTHB
	a14kehXo2Xm6g5W+TSnbipZO0/h+Rmpc2O38d9Vx7/HAzcqpK6hM8X/SfItDRufZdvpYbxcD/zd
	nrokYNgNL+TVOl/6fPJTbF3i9SGlL6EkxI9vaeZqc9V1DJtsuJP9Rswb5WGIfmtbSeD2foNjdbs
	kKe43uGlLRXM8D2z1iHd+llfZsZVvNI5suw==
X-Received: by 2002:a05:6102:390d:b0:7cc:32ce:4c51 with SMTP id ada2fe7eead31-7db48f40295mr427766137.8.1796771419619;
        Tue, 08 Dec 2026 15:10:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484c6e67sm331503137.6.2026.12.08.15.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 15:10:19 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 15:09:52 -0800
Message-Id: <DNFQAUOXNSK2.2IV1C3OHBZ1JO@gmail.com>
Cc: <kernel-team@meta.com>, <linux-mm@kvack.org>,
 <linux-kernel@vger.kernel.org>, "Sashiko" <sashiko-bot@kernel.org>
Subject: Re: [PATCH] mm/slab: do not check the cpuset if !allow_spin in
 get_from_any_partial()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Harry Yoo (Meta)" <harry@kernel.org>, "Vlastimil Babka"
 <vbabka@kernel.org>, "Hao Li" <hao.li@linux.dev>, "Christoph Lameter"
 <cl@gentwo.org>, "David Rientjes" <rientjes@google.com>, "Roman Gushchin"
 <roman.gushchin@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>
In-Reply-To: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>
References: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: r4wxcfpk9thi31rety9r6qug6f1saqsu
X-Rspam-User:
X-Rspamd-Queue-Id: D4863C000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796771420-854650
X-HE-Meta: U2FsdGVkX1/m6koYjm1kxUPnEUnWmM30eb28qZ40T8UWn6NsXpnBKWA7+zb7y2LhzZbS3nkiwmmthBeVyYO1vq+bLxJJ51XHx1rw2O+KKI53u9STbNZoUP3u3G1hDcSOSxiscNUGDuhYend4nSRpVi1jkCk2DmgYYp+rABBYFS82bV2fXuRl7S5qGInLOWvTurhl6DHsr37HvoL5XGwPH9Vet7OYCPewT/R8HEPqDTYgodYt4VA/DkrBQ3+BMdso9E/c7QQtQ0O/8ymjl4tmHp6KGEW0FjUNu4ZCPDxWxIvJVBRVtEBX98xFzGTN4F33x4VApBQemyQMt5/iTxohGU0FSBOEJrbNYfJ/Sr6JnMN0raWU82nXKMziK+0qdxle8lls9bE3ErMhnEK4OhS84C2DX7PgNTpRfFt5ZfPI1mDNv9M2nnigK0AgFwWrBFNoXmqUEpG6Hiugr3A3D8sX0pRi/cjEFrS0QgOKiaNeAfGVBdzpwfHfEaXmqi6XKY+ABuPn9DTpfiGnT6B/OrnaiqEdKGvJpBpmWSJbNfNJnM2MyxopbcNqugW6OgOJFQBj9yPCtMsVkM2iEnESvRixXp5jdrsMJte7/kL9YI2UTNCT4fmbny5OQ1MLr576Q2vB5zlDGecuo2/jwWhoKMuxTuwSste3LurTaXbYKxexlRFUvWc54segTpfXplHqEL7IeLSo18pyqSk0mKn2+kY46gNKWIDT4XTSdT71fCsND1UqEAIBHl8JC9F0+BwF7cw1AKm9zoKgayUek/P9hOecBt1t7ar4cKzPCyZSQWfPgk/HcCFPf1RWANdSzfmpU7X4PMvmO0GXT64TKY8Dz20es6HfYlVsuKDYq5VouxxQXHyaUkPx4fhablIu3CfWvuFPMN/77/WnGn3aYHuUF3HWT6Nr3rYW4szwt54V6BKYYiFONidBC9DTgR+AFo1i0TBsAAOlWTP6vvfISJ98KtJ
 RUCH8F4i
 o4yEsCuX3swA5utga7sOt8ID/pTu+AwWMzZKMsZWLzAg0X8bsDlrKiZEooRu+W4XAv6LKqcTIpqQ2YUpgE4DxIw0jORKzx8mj9MsLI+lxcH6gQ/WSntSiwP8WWWHEfQ04R/L388Sl2wAUa5VSxk8ScjUwB7/nFrl7rN7K76rY+dy4tHcLya/60t9GFSWnF1ad/kTeZU2E8zJm7TVwcnHhj/XjpvUYblE6nSUAOI0mUChAccqZD+BbB41QmgekSiwU4RhUA7Ko37/9X49M3RL2PvqREmlmx4RTwtf9b3IznUkD2jwKClc2KlQNUrMPil726j9+bDdDay0+GSE+MZZNX6ttrIlBA5h5Lf1VJMBn0B7dvhcXRUFGiDignWYR7ghr+GV7nyucBdRXxScmFu+2uPxlls48TRVlQMYOUg0wvBejvAgrxc8G/7OEtAzV6PB3xPHLVL6uwj38D6zCBor7ojNztGKNAgkh5JIg+u2WvPYAZw1T7R5GIlz/Wkqc7QTB7b/OGYzamvI0SJWzc3kuoLRaM8Hl/HE6YNEl8M4oYFbhprpy8TwEK/ybxo2xWYTB0NYPLEXbaYOUeJNQc3NEj+zD51nFQnCbu+M+EdNgOlL5FMnPXns044Z2oQVM1nV48NomKdkI8oHxpNZUPHXwIhAp5OzieGZpVl3hbyGDDgmm71hrCPhBDtCjsbDJupWj3kAzA0q+i2xEWfL52eBndlgEJcmqh9lNIzE9vV4PnU8rnfBFv/xiyYWPw1lwTZMlAfsPufMqscXYqNBRDCBwB2rr6dgASOaXxLG5FbRd3EVUsqvqbIiIgdrY7LawxqklzrpixMPXQnxdG329uE+/5YAwFwmUP6Tk5nQ36hU8cKszWvXBQQO4JrcYh0bFCvAVB+BQsAFGjxXgVhc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 02:36 PM Harry Yoo (Meta) <harry@kernel.org> wrote:
> +			/* Avoid acquiring callback_lock in kmalloc_nolock() */
> +			if (allow_spin && !cpuset_zone_allowed(zone, gfp_flags))
> +				continue;

Acked-by: Alexei Starovoitov <ast@kernel.org>

