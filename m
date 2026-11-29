Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C640C606A683
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 01:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WlZcuzIc
Received: by kanga.kvack.org (Postfix)
	id B4DAC6B05B0; Sat, 28 Nov 2026 20:48:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD6E66B05B1; Sat, 28 Nov 2026 20:48:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C61C6B05B2; Sat, 28 Nov 2026 20:48:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 758AD6B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:48:54 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F01901A0755
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 01:48:53 +0000 (UTC)
X-FDA: 85486472946.20.7E08D01
Received: from mta0.migadu.com (out-189.mta0.migadu.com [91.218.175.189])
	by imf11.hostedemail.com (Postfix) with ESMTP id 128C340002
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 01:48:51 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=WlZcuzIc;
	spf=pass (imf11.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.189 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795916932;
	b=6CIQ4tPg1vHJrXkzyGgdAq5lNN+yx23QwNZ6/2eqRH2AzWFvGIVcKCfU1EfIoth/XDW9Nh
	43BceIDHpqCkMbR19eckFvrN8OxlXFCvn9lBnJWyaONXhn4rh/PZ5BOirqtW24+kbeFDWT
	0IeD1356jsHX6PFcSGLJ2p83dlPU+lA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795916932;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eH607UwrdzmCakETPfv6iHbN7ViETQp2NOwrzB6cby0=;
	b=GaoYVh/j07B3+XZbZZY/k3WRICPLGSP4NFmGYM4caNbQN+PJC/I+Bxo8/xLWkpBk5N6u+B
	A52hxopLoE398SegMmfeigGeun4K61haJiPC2/3XVyYzc0tdWGJLYfCeAcLoITv3AEZHWp
	GcOVEohzItyt1ew1f1iZo7D/VNQIxq4=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=WlZcuzIc;
	spf=pass (imf11.hostedemail.com: domain of shakeel.butt@linux.dev designates 91.218.175.189 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=40bQUcE6WkUIQ03Rbl2KNBmBSopFqla4WFvUQWUsg1s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795916930; v=1; x=1796521730;
 b=WlZcuzIcF7DzYIUiYGZZ/w+nu8lE/KrsG/9/3zORl/1cwOGtS8Z12KqqNEpi8TP+3as/qr3u
 DaUQF14ksqwUTbeMMcFeVXhBj95RYMNb+N+cidN3/klCSvOSoq40OEKmeR6OHmwzqO50ZcPy+rI
 0AxHHWMFJO0/ZpkJ20Y6HBRw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 3150b0f319e6a53c;
	Sun, 29 Nov 2026 01:48:50 +0000
X-Mizu-Trace-ID: 3150b0f319e6a53c
X-Migadu-Flow: FLOW_OUT
Date: Sat, 28 Nov 2026 17:48:44 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Xueyuan Chen <xueyuan.chen21@gmail.com>
Cc: David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Barry Song <baohua@kernel.org>, "JP Kobryn (Meta)" <jp.kobryn@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Jakub Kicinski <kuba@kernel.org>, 
	Rik van Riel <riel@surriel.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/vmpressure: exclude costly-order reclaim from socket
 pressure accounting
Message-ID: <awuEYkPEcQEq-1n1@linux.dev>
References: <20261127-socket_pressure-v1-1-1d3a60c1dbb7@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127-socket_pressure-v1-1-1d3a60c1dbb7@gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 128C340002
X-Stat-Signature: cqk9e797j6d5d6i4hhqizmdkhhxq6ow7
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795916931-160727
X-HE-Meta: U2FsdGVkX1/JhRMY+n602Nqdy3lOjqwzjXkR7ZFzQz1Ap3PbVK2ZaoZ2Cm5Y9WLONY0X/VpvYMvQ3/ke6AgqB/umFROVA60y+7JrD4h9ut02bSnn4RCJbkAvIPd1Q7aLYnlV+a0WkzjhxkTdk3+R352MDTqJNeMzKu+WScMkrYU1Aw+77x9rSBttsKZ3WKfef7foqa8rp5VgepioFLwWZi1PAzW1FeJLJ7S9lIn4e2KMTJ2YZ5sbq6xBp4uoBJtX4DzDEKpjuwmF0qJBxuF7ZvnsQyQcolRQc+FcK/SBDEm1ks1qemnttXWbuqE91PfeenSiXSWDlFfEq+UR31jN4bW/4WB68nKFFl+tRLfKJx24aUUesplM31KdcSW2uYi4gcw1NYOoaYUXiQrXhm6cC/Dcuwb9M0f6wSx9n2FWOvRceGZtXtFKn7jg3gnQE1CNkBFIvE95IiMFyzDmkeKie5/VM1arsKuNTSpgw8tFBepSJ4FJy71xBma8MLo5XdOVXf164JfKMYHotWhOFe05YeIq66dEKNu93YiBeVmVuv4qvtFfe6vhPQQATW6QvzrzmDCXmvkQqg3XTANBd1s1jwGQz1CBEBSa/7cKxrZt2IClAktHccqfefrrr/FVLhWDyw4BBPq/29qWx4Pz472FY2A1LxTyek0NDasbnG4SR6FH3a51xAw22DgXNeoNbWiCXhxYn8TcZIn5fGq6lMJ/0Y787CO5bbz3qjyV2Mh51j6xIknky7bkK4qPPXdCsk7fIp5XV+HxOaDBzeT7934qIBXyTszGc3iEu1qzxROL3ildrgYzpkN8OJLBDURiUoK/UPNlmLyyBW6RQ6W21uhQahiXipiFUc0IF8Wo3m1qCHxm74GhjRx/fWnbaPLdAI3Bp/1ffxv/rhb6O9k60Se0wMoKcFvo7grO9ktW0LpDbtTurL3F72J5vSg3ikS7gSCjoECsAbtgQ3dn9zgHwqM
 QAWM1IdK
 d/H2o5HDCvb9I0YoT0L5oFcwUbisQR63pBDa20qOKMnuZu9B6VkTKs/tkGE/if1rChidABCUUtsNchLRCA41EuAwifJ7N3Y4li2VqIyxwo+xr/k1Ho5VVUjdCsehldOGJXldd6CDCBGuPVjg98ZvjtBlAuXfDgtqcQXA9aW8esXK27cTJTDpd3M6J5Nwi9O4wZgVmvjVajyliWx1Q2c3SMvKxPZI2DTAmG+2r5ALHqkuWomVyIfPGnz9jtSYSgvb1Kj0b3vndxQyOCEstBYxal3G+hA/byiTLvNvtSV9YNvfYd3bULGjDY3Wo81csBQzkzrPr4cZIWKzQ6/LcZqYSNROPqmcf8q24KK9inDSzkDzij5FdRJsRhV5HBGXPpxS6Pv0HJqlrlija2OddH0zA6rBnqen5cnhvGiprbMxh7t4S6fQdCMN0ApiP37q3NsXYY+By1SJP4I7TkXFW2C5HfbgVoVapDd+41KARjW6AnsBY4dnCNgYCxBKzUt2iTbAuZ4m30ELwKWNYNhJTPp0eaa11xHngn2ai6Kj1N8KvqYmBj7fqxoZn56I942N2sW9i0C5ij3+iOu7N0BA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 08:27:02PM +0800, Xueyuan Chen wrote:
> vmpressure() accumulates reclaim statistics but only checks the order
> of the last sample when closing a window. As a result, costly-order
> reclaim can still trigger socket pressure indirectly or discard
> accumulated low-order reclaim statistics.
> 
> Skip costly-order reclaim before updating the counters.
> 
> Fixes: f2a950170f7a ("mm/vmpressure: skip socket pressure for costly order reclaim")
> Signed-off-by: Xueyuan Chen <xueyuan.chen21@gmail.com>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>

