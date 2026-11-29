Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 324B0606A331
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 05:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=r2p4WjDS
Received: by kanga.kvack.org (Postfix)
	id EF98C6B05B0; Sun, 29 Nov 2026 00:01:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EAA246B05B1; Sun, 29 Nov 2026 00:01:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D70936B05B2; Sun, 29 Nov 2026 00:01:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A88A16B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:01:53 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 04BFC40777
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:01:52 +0000 (UTC)
X-FDA: 85486959306.19.A8D2FB7
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	by imf01.hostedemail.com (Postfix) with ESMTP id 198EE40003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:01:50 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=r2p4WjDS;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf01.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.179 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795928511;
	b=kk/cLTeE8Xbg2fohtVy6KDh7M6G+yrJlTEL0Eii1IM/WSLmcWFbmBotGxCC9GSYfcDh0aw
	5u1NliiZSphYM0dmgAPjmaUDEh4TF/5UwkW/24GMqd66mDoWwEVb34eWxo0SJHsfSPvBtm
	Vow4hWyH2y6wAfzPhH7z7zypDdxDRoA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795928511;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=lTcTf8QlBZFdLO8asxsqyWuFSo+zKaveNiDf46qGM2g=;
	b=RwEfQAkIeqthVOMRe98cH1q71ZXx2Z7cx6m5FZqITZtz6ZDqL2n5q3UikxHT4BrVYAcoNO
	op+93taifVYTUQOi7Yl+8jd0c4oakA0eU7wLGcpWk4mRjirx/5npthoBlEIBn98BnJAkOV
	HAU6TQuhBahWyLNeiU64z/atopDux0o=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=r2p4WjDS;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf01.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.179 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b360828905so85538987b3.2
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 21:01:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795928510; x=1796533310; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lTcTf8QlBZFdLO8asxsqyWuFSo+zKaveNiDf46qGM2g=;
        b=r2p4WjDS4nxTLloDMH6qsWwZE8OHgsvBdQtv9NkwHyLkUYyvuv6UURSoF3BxTDJR44
         1CBJ+cVH0PV8xoR6tEUzGE9yKBb7TkZWyYq1VQADqcXntWA6JqgEzdeay0apfZbfz9ak
         SWRUyv+tumkny/qnaVBsrLoihsc6lSzJj3Pl0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795928510; x=1796533310;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lTcTf8QlBZFdLO8asxsqyWuFSo+zKaveNiDf46qGM2g=;
        b=OlK7nVL44pm3cjnHjI+5xGj4/sVq1U5RBQdSKizneSRwdSwY3+0torYZsk4wR6pgc5
         x4VqmHRQt/KQVmtvgxHP0v6uxPjudTwl/o3NrTY4jL93U/eatiXlQjYxXzqXSIbfTTk3
         GHCHic5bP6oGcN9eRYWzqY3K+KDLYXfMzoYsoW1ZCZHP7j9A+L0wIQ4I0s74oz+kcyt1
         H30Zln+/WTIoi36cHZswCtzZyoPJqzlUHdcqgQk9wLso6HjK0908lNCRQzJHK805TTYY
         q9gMFTiyZcTKBEciQiUjkMwBOQqbxMwHXW9MRcgmzdukdOYPzIYRYF/9gIvgmC4uldYJ
         d9nw==
X-Forwarded-Encrypted: i=1; AL+hErFwV7NPHcoa2vnWJVsK04gNnCBa31j0u7u/2+Vs9TcSG37N7dadPyDOPnaMUvuiMBZQKkf1eiPJOA==@kvack.org
X-Gm-Message-State: APuU4Z8GieXTmYSU1a+hHiyyHozHA6UnhmUUg90qB40DT3SaJpjvY3IT
	bbWE1bJlhrVFJI1DDQdW7jQ4cSBpsnQ2uA1f2/HN1nDWSyw++G5Mz0XVfhWhP/nUVz0=
X-Gm-Gg: AZFdTZdRtIs2jxmfcCPhUVYrkvwJLYM1Ow9AusESiIlbDKbRpBrLOK7zMEoQLVC61B8
	v4FIjyufk5lacz7oESpEhuJ9q3glU1JshxehVtnjX9ebA4uixk4Oap3WtdkZlqyT1FXDeCUNvd3
	mnq0myHAOaWMnTPu5g2fBEfb6Qa35KZ0m/VYaZtDjPDUfKQ0TVtmjkXfZdKKYo8nRlhNGnGV5ni
	CVlfLE2+omJJ/TC9oByvE7REjrFq9pHQQ6Dqm2US0EziIebnlV4wnAo4Y4ZtIUwPZ/pd/xDJNML
	hYi/pf3KUUnD35Z9EKfFSGUVx7rwxBtYNrl5p8P5DHDU/2EY93ERl0K2rNOqKv1bb+1XEMqwTwS
	YXS4LC22TkHbYBzKRAUL9iuizFAUVF8sXSideNOhvhGCRbHH3HJcFQH644b7OHevSeEMlRVaKNl
	C9c2/BeUUYt23Z41FOY6tgfLslklO/209ttnZqaXZ0lKFSGa73famnyEIHF0AaOrouu8RRETkmY
	qIz9aAyglKnOXjGif63fOvaxgevB5jWuiYLNYXQEWYn3WqHFGIUY0HbJRDN/K35cEGqtRHcRd3j
	88cTIw/mcd8A5WUMc1dPuxtY6GGDGgIdxaTvLWws/x4N9FdjRTv6b3mxbQD3b2KvF4XQwI/2vjd
	W6iBKdcvMmdhK5p9WO44rqI1yeepNtj/3mOAHFZUxipXT3TPtENd8ySpjsi7g7Pk+kH8CMIUnaQ
	I2QgovKxJc4gfsx1fMF0LycUjyxvnrBOJvxzv8iKO6kl+73BLlxtVxmyhWHnpfa/8ihhpj1PIqQ
	jXJsQS+jSMERqw6LOr7JKQk
X-Received: by 2002:a05:690c:698c:b0:8b0:acc6:8e81 with SMTP id 00721157ae682-8b52031d1c0mr107810327b3.1.1795928510088;
        Sat, 28 Nov 2026 21:01:50 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b56fc6131fsm51652787b3.34.2026.11.28.21.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:01:49 -0800 (PST)
Date: Sat, 28 Nov 2026 21:01:46 -0800
Message-ID: <cover.1795928397.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] mm, kho: count KHO bootmem in CmaTotal and in zoneinfo's
	cma
To: Mike Rapoport <rppt@kernel.org>,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    David Hildenbrand <david@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Stat-Signature: jrfpag8n8uw134bbfrdne7563s5r4z43
X-Rspamd-Queue-Id: 198EE40003
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795928510-439861
X-HE-Meta: U2FsdGVkX1+n4dnxkucYV/ZhAule8I/sJ09xLZF+QtLKt35DdSOZ6hSMDVBYmO0VhFEPRtylpFXIuj1iD17ybKnyPXrNdMXD//dlKgJX7jc8Y7aKSC0TFwcDmf6M4etM302UZGTPCYOzjaU2WgpoA+qTyxtrG7Mmi29JxLjdBnXf1e2W63e/uwJ4Od9MCo1Psm34tjSzSJI3Yf3PrNFtSwcmLWgp+r6837uwyFQo2+Ek7Bed5tqkP1pendwxKg/cod8rFk8DQTc4wSkLuphxzj8xj+YCmMtJVcaJZuPSDydb0LoBENE7qzsGF65dk5lMm/q5OkaM2C0tv8XHSUfiwG+GVn0OvW5Ywkz7nEUVIPBC1hExPq/MbNOmmdir4BM9VUXkyDuN5BzCEtMmIubCFnCWr6Jj9cv9QbO+5eF2Qk3meAF1CGdwXkvtlOUze5QWcVyLBfbXn2ZqEm7hYfNjYajRe0+Sjlrjq3yD+OvYyNNMp8a2/4Ck/fq4yTpSaOeAAV1dkk5Siq0SSdQ5hGDbbaG4WxJPUCD0cshxRkXMvT/NrfqFFvposARidXZPUcX+ukKRI0GVyIGWNURtHIis2gHlvD1j2mSXEkHr/R8Hkeb2YBZhMERQ52iHkt7Y3mz2jYJUH62a0uJhOiTcMtEbymHkunqa0GHAhsE67HPaywt8Y4E7qoUPD69VL/94/wKlpAKTkmVFi8UC6sViniOpZ5aWVDv+2cHxc4wHe3Qm2pvv3oDRf8xT8c4IoPeElLMRenuOmrfPOlKeBbp2rbN6njG0VrgrdsilV2DM9BkJGMrAHXMDeyOpnBVIO9O6sCZQHlslJqIsoMNu4cxyTU2XVf+oGfbXdkBLpoP7qwO5dkNC7TEtkMlUx2kfre8mn1+HRp9ZcK/ml0eDKla8zj3twqgvx6mnxHXZGNHZsg80cB4PrwSRv9c/EwDq/9aQ7rwaNV8MuudVOmv2LpikZCw
 42YfoB5Y
 MreeFPfqOEnCyNvPVwTiexLlhoLHD9xIGPO3nI2QTGXEbpRjVFQ3gmIk3uIIP2CqD8wsHQrS/byVwh/wcza8n9mEoLsX8waE80deZye3llaWnbNsMkD2bZS3kwovCODOPOcEs7hkCOLLO1g0++T8aYq1ZjrZUw0hYhjqi0qMMhoV73WB1c9CBbh5+Cp3DjHa/cODug4d+L1OfOC9ioiYlO23pcSIW0VXn75eAaJ7cabxZxM4+SPgOvRDbnO6B9IUcXI0T1viEMAjBBvHYkB/cS1psWQojG+AVs8WZcfD/jj/zcIM/knqpbP+YPOoMTshwnJkoeIEhN6aUuz+8o7kCkQS7Y7Ys0eCA7w66vaCIoZqAV/aXVia7KrQ5j2tvubahQ8czzJIKyCLCzS7i/lUCdALXmqHbs5gip7S5u0IV5HSs/ln7Hvq2OflaVrHkWhZKGYmL+wVJ7c2RMWxGAnbxQuq5iAhohjRdZITyKhwXOJUBZmYPv9qO3Q/0DQuWq4SIJkodEf1rMGXymZP8LLdLZ5OgmxjN9xa09PYhOeheYR/C4yGHsY57pTf5jH9gCpumz5g5Jm6r/Nsw79lDIEV/mtMjvE9QSX9kqp+jetGzVQklmmFIJIqH8UzsdPCyl21j+NyPpRh4kGMZ4ipcxI6lksohXsRbWb+CAUqR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

KHO bootmem is handed to the buddy allocator in MIGRATE_CMA pageblocks,
so its free pages show up in CmaFree, but two of the CMA counters leave
it out. CmaTotal in /proc/meminfo never includes it, and the cma line in
/proc/zoneinfo includes it after a cold boot but goes to 0 after a KHO
kexec.

Patch 1 counts bootmem in zone->cma_pages after a KHO kexec, as
kho_init() already does on a cold boot. Patch 2 then adds bootmem to
totalcma_pages after both kinds of boot.

After a KHO kexec, part of bootmem is still held by early boot, like the
kernel image and initrd that kexec loaded there and some of the memmap.
Those pages are counted too, because they're still in MIGRATE_CMA
pageblocks and some of them come back as free CMA pages later on, such
as the init sections and memmap pages freed by hugetlb vmemmap
optimisation. Leaving them out would let CmaFree overtake CmaTotal
again.

The bootmem added to both counters comes from kho_init(), which runs long
after mem_init_print_info(), so the "Memory:" boot line doesn't change.

This came up in the thread about making bootmem visible to monitoring
[0].

[0]: https://lore.kernel.org/r/2vxz4id3wgu7.fsf@kernel.org

Chris Down (2):
  kho: count bootmem in zoneinfo's cma after a KHO kexec
  kho: count bootmem in CmaTotal

 kernel/liveupdate/kexec_handover.c | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)


base-commit: a8d435799f3c87231bca0c245fd9e60f31e45135
-- 
2.56.1


