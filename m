Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 23818606A33A
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 01:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSZZLk1i
Received: by kanga.kvack.org (Postfix)
	id B81B96B05BB; Sun, 13 Dec 2026 20:17:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B331B6B05BC; Sun, 13 Dec 2026 20:17:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A49386B05BD; Sun, 13 Dec 2026 20:17:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 5C9DB6B05BB
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:17:01 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id EE639120216
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:16:59 +0000 (UTC)
X-FDA: 85540824558.06.32B00C4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id 1E5E9140005
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:16:57 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TSZZLk1i;
	spf=pass (imf09.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797211018;
	b=koYlrL71X2/c7T2D3/RuA+9d0gh055FWbR0FoKCNqBEMG6DJVajryyk1rAn40dGBOrb7dL
	nhFX6wPlj8QtG7CnEmkR52yluglayzXbjWG+br5FrPgP5kx/MMpaS72FmxEYOC/6wKh3/5
	lmHxjCH48OWA73IPXnUPbqbNMHC6flc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797211018;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GmUmyK9eCBiGFTgigIrt4qfSxrXmSIxODONbc/7coYo=;
	b=hd5327TcTg4P7X4katp4r1WnWrObc3wmqvxfda9ypcGhX2izlr0BqT6BiKtj6iT/oadd/t
	9zYclsYy2Ws5ZTgrlbe9B7oIQOAB93GUMj+r2ln9UHCEHnyVOVJkf3BZsEdyZBCdJEExNE
	C9iGUzoL34L26FJqAMlpQ5EaHphRJAQ=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TSZZLk1i;
	spf=pass (imf09.hostedemail.com: domain of tatashin@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6A137443B8;
	Mon, 14 Dec 2026 01:16:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACB041F01806;
	Mon, 14 Dec 2026 01:16:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211017;
	bh=GmUmyK9eCBiGFTgigIrt4qfSxrXmSIxODONbc/7coYo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=TSZZLk1i/nRcFLDQYgBHCt0e87hz1X9DT4UPn5W/S9EzVTAx0OaK768UyMK3idXQA
	 GKC6g1G3A3JM+kry65DNZRb2O0tCmDe59hCNebc/BwAhc9RciAKZIABXuN0zBKQtot
	 M21Zo1WFim7anVrghzgj3R6XLY5Qu71O46wm/jvKBSSuDCC8eX2T+vqT5gtigO52Jg
	 A7/AQ2z1LDKmzG8AJ5NOgqJj0wpyAohn/njUy7xK4jdjVfrdLa4Lfxyjd2xzzncrX+
	 vxmllPToBZNfO6L2U/4pIaFUkI4pb9ylOgXU0VoZ0AYe238TLLNTbnemtKEULBx9N9
	 GDEijfMopoMCA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 18/18] selftests/liveupdate: Test block accounting
 of retrieved tmpfs files
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, Alexander Graf <graf@amazon.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Christian Brauner <brauner@kernel.org>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, "Liam R. Howlett" <liam@infradead.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Suren Baghdasaryan <surenb@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261123233924.3970932-19-dmatlack@google.com>
References: <20261123233924.3970932-1-dmatlack@google.com>
 <20261123233924.3970932-19-dmatlack@google.com>
Date: Sun, 13 Dec 2026 20:16:34 -0500
Message-Id: <179721099448.2127881.7186800300945049905.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=566; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=g6eMwohTfZcXtmK0RRQYkv+N9spxel+PS9ZgAMtJMnc=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrH0N3CQ2d9YRB1cdY+EoxDmXz0aXoOxwxZcGrt
 7WOGHXEKVSJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax9DdwAKCRC7dyhM23N6
 3phaEACISyd/ImXFwRfbhtG1RgUc+KD/Sor6JcPXU57YiNGjfDc3t0yUNW1jecRvDlA01Eq/rt+
 /8wWxa5BILK8e4jiAR39HreWYje53vK10b2PHiEaZAtS0t5FOWzvNKPfjYoYi5iNa7t9Bt9cyoE
 mNYlpiMiOI3ULr0zx69Z5rH8aNMihAI+ZdH3Ju0GSSBRwygNuarIEv3rWzFfCm8AMYzYukGAhpe
 gcWLAoMhOD9gBUJ4QZ3ntoYt6zKd442JGCz0F5ieHIin88G6BaPMXSdhTaXayT7djnqKxM0OkSw
 /GMkT+vGY2ldgLC2t8XnTrp30Mq4P/HL+AKywN2BiwiYL4T6mTfeoxjNp/FV/ZNTKTf8W8mNRkf
 /z7XI30AC68wKb1zArv+OS3vvywIgX26031f/CY817aXoUHcpfzYmC7i+/5e/OZds/r+px/Prjx
 2Nu71s3BxD30BrK4T8+UlS14VE/oLE05Y1Y0xCFcORDfLWFH4gSoLJt/NhgIRjUvj/00ZJJ171b
 7tam8QPzqcv2xlbuA4cymsQin87PwRuy2eGNYm1DSqCQFDezb/f2KNz8LXeJdmgTm9x9YE3cXgo
 PDKgFs0fqIHRQOl2N+6m6KySqTpvWtefCpbXcZZqV1yD286hnEVYzmzF8rNa6Ys/Myx4ngzBPL9
 N2o4Ce2ue04aiVA==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Rspam-User:
X-Rspamd-Queue-Id: 1E5E9140005
X-Rspamd-Server: rspam03
X-Stat-Signature: 1owpn1edi7kug3hw4yhsc8ki8w1msbpr
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797211017-491315
X-HE-Meta: U2FsdGVkX19UmPhK5utQZ3XAPhS8EaiiThUFjht2otZJM2Qlq3fhSqEvXyyWUZDF52i/Marl/C6aSz1mEWA+fp6x8UT8OUx5Gvy69D0U0CQg2cZmP1B1zUXRbNSCkVoxIponISMAkRDjEfNiZ8Omsm2QEjJ3TVflK1Kw5zYGC9iYQBIkhHceSLmQ6IN18SrOG+UUpl6jEcVS5zADEjpK9Zwf8LI/avBxjMUXbu+wVW+ny+N/5zjs8zJlNBpyxWy7nM9qjqOkC/utM6aCw0W5BZDfqGVs3S9gJRIgggnDOB7QoOnGfH9nNwD/tNzrIsH9X2j5iFyASWWykQj2uARONl2cQtdn5OnJ9pOkxVIjezEIKZ0R8qQE7NLUUPX/X96TzJiYR0IglyI2cDvSTDt1SaDOzFvHy3mUM7rCUwENbdDaXT97BQDKD4yuxqiPoKMD+vEc7KE2+zH8wV41L+I7VdmthYeT7CxZw8fKpB+p6TxK3osOUaDW0HhXZnJxSva22CITeavu5EdDZtUPE/5+uThQXBxGLfSKkntbeufEQjcbSxRejD4GK3nfxvbYgTYicIrwduGbsLypJszDNYTmefbyVQm4vZfNJ3h0SIUsqu/Vrff+bgmTsbSDCQSji90uNg0MQf1kxfeySgqahxO0nbQWqavQvqM7dUZzNC/g7mjAfBXhhzqQEGQkaZuKTzmfT2EbDvWnCL+LorDSpYVLbLQgde94fynhuTjZIfRwx67nIrDNwy2QfPBrRiAF4NsmVUHhmA+wDn0E55lbzNb0zGsF2PzABOIr4hU1JYfT1Xw3DxAbSys3gOqEF1AzUz+aKMC06TeKLbzVnHx0EiGkssyi1i0YQZt/9w5siNHGbsiSQMShvWmvkTaKEUVTJk/gnmG8g56HXCtZtGx9sHliGvV2okv60ApF6KfXkhtQWrEHDuCWifp59fznFI1ZSkv4cJyzwQjTcYEvLVwsyjG
 bGL/NihU
 4K+lVXWY6m+Rl+qIM279wKdCMWpuTZJzlEuv3a4mFHecJV+4zf7+t3npbHIPqk5oipGDFhtyDywTbFOj18r/M6MjEeLQdG9I91/01NhNnxCrDXc7xrxsA7MhahVwLPhNVUOhSBCksfF+k5Fsyb2OxNeZOuwvP/1/SeQk2WKLguaBY7XP/gaS06+lDqgg3XLxlf9Hsi/KVIr1DCusEjLRwZE4Sr34BIgnnN0OcY+m5txec0HIzjrGoehBZe+vVLLpfCKf3oCpxnL3alh4KUSom0N3y+bW0WDBqOpRjyxS8BJdQk8keYXw+DYGEAAEIdTAEvPqYrgakKQ6TNuCvxTfxJikOAEpRGIPJ+fe5qh1CjY8yE43EgHB25NCJ7xUAZdmBsQsVm+NM+xrY+wCHERflUAWmQm732+5fjlccNC3B7U5XfLjIO489pqDwjXg1xBt8J8TlflU7QF5obvymEEZfMHRK8q/Zv0qdAUMJQxHfXHm1jHo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 23:39:23 +0000, David Matlack <dmatlack@google.com> wrote:
> Add test cases to luo_tmpfs for how the blocks of a retrieved file are
> charged: The file fits a mount of exactly its size, and a large folio
> that extends past the end of the file is charged in full. Running out of
> space on the mount, or hitting the memcg limit, fails permanently,
> leaves the target empty and nothing charged to the mount or the memcg,
> and the session can still be finished.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


