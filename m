Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4AEA6606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 03:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=EuhBQ55G
Received: by kanga.kvack.org (Postfix)
	id 6BEDF6B06B5; Wed,  9 Dec 2026 22:49:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 66FC06B06B7; Wed,  9 Dec 2026 22:49:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 510EC6B06B8; Wed,  9 Dec 2026 22:49:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 060496B06B5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 22:49:19 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6B80840602
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:49:19 +0000 (UTC)
X-FDA: 85526693238.11.3972864
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	by imf01.hostedemail.com (Postfix) with ESMTP id 86CCF40005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:49:17 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=EuhBQ55G;
	spf=pass (imf01.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.178 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796874557;
	b=iFlVjhtGsEUckmI5c6cpx0cyRajJdWI1U6TcUV9HMpH6vEbfTK54Z3r1wRbKAbLlcEqe+e
	lSRtPzNRWBrtjUcLZZyKXtVcrIuy12rH/KjBrbTrBi5glWKfbFqKLy/nAz+ehuDFi1DIJr
	KXIxcWreRm9TeQH36PG5jDcqDE3oLlc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796874557;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=ObiQTTKIEwEJys5TDIO26QsQP7YrJaI9QbEmROix5mrB/3JIVGdj47w7RuFM0yC+AhQnQQ
	oJeAjSnESQDs9PVVgYxpYBFAu+uCW9+kHza4Q1Y5td9sxMmMzJtu0C5ZUFfPHSnz84NbJ1
	JQ7lCNmgS0ZdBIByPn8LNACpaQdw0L4=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=EuhBQ55G;
	spf=pass (imf01.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.178 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b5e346b658so18505377b3.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 19:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796874557; x=1797479357; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=EuhBQ55GWSSog83BiukGgnEE1K2rQEdNWS/hK5ADfWe9JSe72fmgIJV2s4jXLqQXvq
         iaOVa6MUng1xCNY6BhSKGLGsVsaYv5k/5117pVJD1Qack2GYg6VqU6swbn90oiBR0lEA
         0FRHUl1Ji5AUadtLQYni/wciNkFbTHQ5MTg/E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874557; x=1797479357;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=AcOCN8EUmI4Hw7fg92cTm/vk3Z9oPali3WtlU0eKHXCBYF64mI3WqqhGy3LgL5K8NY
         giTXME+ctZy5orzY5RHFeGJYziKWnYA37phuJmFQ6pnPRDmEwzI+khy9xos0GWYweNdP
         9M6or+OhMlmGEQITsRm1ejTBVQ/OmpQLu5/5t6mI3Gf1WkUJyzIMIsh1SqX93b2SIczd
         4urcShhZ0aEHG4eoTmtwJ0+kz1ToA8RhztPhVwDZH+eBuSbPoBr7rId0hAMmwk+toAgz
         B870/Wf1zvmtifnjKzzYMq78sXWJtzGMTJG4kafjtV5suGyzP34nBKpv/uPBPcb0WCvo
         xerg==
X-Forwarded-Encrypted: i=1; AL+hErHovZNllvBfGJevt9WdCLieWrYRPonwvucUJUs2eSY3XOQ7Er9DQ3nemCeL6OEwn2fhmEcqZnb3Rg==@kvack.org
X-Gm-Message-State: APuU4Z/osRo4FyBwaacl/+C8BQaAwDyc7a22sRI5lvA21zU7gYQ0OevL
	ZeOfqdEpKJOJrHPeTiauMpbj4tMMw78m0q2raTttCKLQRijdotUrJugJ6Peioqj1wDk=
X-Gm-Gg: AZFdTZfpKujYPARvcgqr9GVPHf6aHx4/JHUWYsInGuHBwwpSKgegBhvIZosbtT9SAwO
	SxyS/lpcgG1mwBh71tWdJC3JIxmiXpnuB3WaJsl6ZJhXpomoBZUJ5uBtpF2AUNPjzbwUwi+64pi
	Iyl3yyzsKvLkT7FB8XwSeyYaMR9xDNwJkVQhUCzKc8z0ak7ieNwdu7Hup+BIV9BujdVecI42y9U
	gKO9Z/4c+ZH6GHxXPQ9i/jfsW+aAHd+Yq/mKEALnkfWTmQXNoeIjOh7iHe590azimX4/kVwcuxh
	aQgbfEt0QsBDBNUlgktIm6lRBzC5xvhnOWtPnc3joAzCXcauxXw0a8ZaDHZdFjHGZqjyGtS7wNo
	tphLJUDFlSbbpofF3bcD0Xr67c+d56ThBf9npJwzriqZXfQ/C1wIWVbmrxauzKmK1BMMZoFGbaW
	YapCvaF11K83Rh2tiLf01IDHfpZX20s51V0YRQgmyTL3TGrFy5k4+wNaf8cGrjG5ufiw+aXWygd
	R0UIZw9zjkxlnUer+CUq8m5XMCqsIXiEafnjv91YIKs5I4HikjPtX9+VA8lN10FDGXCMmnc/5OM
	H4X8LRdpjbgeVB1/lE/69f9W8ZdFbfIRFCqC6/hF9ktUALzfrbAWd/TMrcxcHdrVHPQNR6M/6lM
	5QBv2Uo5ul0eV0Zgsz2dWmmn6XWSYA8tfl/phusnhffStdE4WhFq1/fCN3C1siyoLN2ZUw75/yj
	vAKH7rcWtocezlj9OYaiTdm3VfDXiJ7G2VpXLvRWBWLaprpbGexGlVW4PX2NDoCAgid+Up71S+w
	gI3s3x4OjTG0Tm6VpQ=
X-Received: by 2002:a05:690e:168d:b0:67d:a7cb:7a1d with SMTP id 956f58d0204a3-6802db43afcmr2717183d50.64.1796874556565;
        Wed, 09 Dec 2026 19:49:16 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6b3asm2366840d50.8.2026.12.09.19.49.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:49:15 -0800 (PST)
Date: Wed, 09 Dec 2026 22:49:13 -0500
From: Chris Down <chris@chrisdown.name>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
 jack@suse.cz, david@kernel.org, axboe@kernel.dk,
 Christoph Hellwig <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org,
 brauner@kernel.org, tz2294@columbia.edu, ritesh.list@gmail.com,
 chentaotao@didiglobal.com, ziy@nvidia.com, bigeasy@linutronix.de,
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com,
 apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net,
 joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH 3/4] mm/filemap: don't drop dropbehind folios with
 interrupts disabled
In-Reply-To: <20261202142513.2951661-4-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
 <20261202142513.2951661-4-usama.arif@linux.dev>
Message-ID: <axohOZZzSwegDjmb@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 86CCF40005
X-Stat-Signature: bjbiobbm94xt7hsxwzk84r49riebk9ph
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796874557-445555
X-HE-Meta: U2FsdGVkX18/q8gnGy3s3GKd+MzpS9EbpNqssb0PPl0zw37krdcTyUzxSXwP5UqB4OE7VdPXY4gYm7meJcph/fEbs4hKXna76GIGOc7O0Gaixcqh1gArJkzyQe+AFig/w5Rw6radh30/sIg2y4wzg5tnKjU/Vkhrjj4E1HyRmoMPuWkoG4Nkm/6pl2UDssfMhNLeiB1dWuSsxn7dnZ3Hr4veCLTCM3njdIGqHlv5DX9mjqwxaqmoYr7nVwtcGIL1Y6OEXqPgalLsfwYjdNef7pZSqZ74LtYMLUumhikL+6WdaU+jaRsNRlLO+HfkSXZGNAVP1EZavilDvPLEmyGbgS5j0A/Zap0NvwVlI7sg5fGQboMmbIP4cmlgO8Gmlo4E33x/lDiiwkEvGL7Na99hHrSGqENF3yEc2oiC4D5Yn9RMutGuWaerj9LtVe0Hw1/VpopMpd+s4lI5JF2u/ibWDJb6F7f4WlnDuajZEOuLEIUWwsVJDayPH2dvn6ZEKb6JitTY1mXJfeOu3j3pMgh4d6G4vzCPKmv1DnnYdmewGwrWmQG4wwSk41unMzIr7fK4bzfzWYgz3znzFVwmvDTLutjRBzxW0BzGjfY5vw1x3TxCS9vQfHyKKyamrbcOTr9QsAz4TDXdePwRcrv0z4uElYysxZDn3v5SPk7r0KLJhaHGdR4wjzmdHczqmO1imCPM9mnbpWXGbxKuS0uL0tSX1CM4IitzLLV9arJ12TQNmUchz2o9eRfC1GGm4HDpfGwsXYWc7/k0FCnvuvoQGvYrGKtMuzG4NIepFyVi7kpI+/IPp4Li/KxtRdQt2PG761uOqqQOPMMb15hxrPfCApgCYr1cwzO6jQ+EodXPgxATApqWCFG98HXUbsD7Wj62V5OX6802C5VluSVa5ly+t64EjkbbrQAfokN9q8BEofOD2YvkY9AtHEavGRcMJD7SdsTfIpMsRRQw90qhBYPPl1O
 cJuc0/Wt
 VslNgqfX8SWY8yGnS5l/jhBiUy+ZcG5jljdvnnE20tpRaQOG01yRBK56kyOpDgAOQ8pFZkUoBvcFH+3vsWYuID0nvFVP/VajLQVuu9cQQeyYYvMqSJObYg6O+oxmJQb+/Dz5GnXCpyuQC6z9tPiCcygcgR7G92hmD/F3knx46mUzMi10zSumZYKC43X0DAATC0GcUblGDY01MJ5RQN16+bWciVbYJs5csiCweLRAxjwpTBYK567yKsTUMC+FtIGqHLKQIMeCjaWGX82YgTrBFOst2ASHstUOvpXaK7cF+fOG1MiaYe2bnZUSQrrpvUptslssghCnQpfIBTuZxalrNQN8p57cK2vCeL90O5m3zcFgW9Cb/aHyUWSjPHyTsXf8+QAvDNk1BpqZiovuqOt3nMxI6EBdEUT38uv46qlCXcjGWxMHjzu4mG0/PGy1F+VcIpLdvDgD/u614F7kiYVrz5421cWLUbPl8qV5/OqTLZbVy9h5nS+hX6kFd3rZgG0iR+/1oIUbHLvlpp+P4crqrv3QmZsuM5YpGPod04K2/LffrBexSbfbadgvurPs8bv5v3e5FBBb1JVSM22DIkUqYmvPVh92imMe2LUZdEGzuAzLKeg34RUpjyOJoksupNwv/MDxkmxmIuKRJkG7bRxkRQ5ffjX/XBDULRG7euJw4Zo0hLXd1zpebhNgTcX2Ef0QKVurGqsPeT4XKKn9v+hXdLZ0IG3wpKdJKjnXFJkOP2xQ10t362gaZZgsjs3xjVsgJI8HATJwZ7dEdiAVJwy4QL5uxAZfXTSdA4al0EY+Lce8vCf5Ab1qVpGSStkIrB89PLnBWrBDqOK2N0/iNrMBNvCVnhw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Chris Down <chris@chrisdown.name>

