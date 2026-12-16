Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67C77606A31D
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 11:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DsYsTxp6
Received: by kanga.kvack.org (Postfix)
	id CF5EC6B05B4; Wed, 16 Dec 2026 06:36:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA5F06B05B5; Wed, 16 Dec 2026 06:36:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BBBD06B05B6; Wed, 16 Dec 2026 06:36:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 327376B05B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:36:58 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BE401A8737
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:36:57 +0000 (UTC)
X-FDA: 85549644474.20.1B64228
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 1112A1C0015
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:36:55 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DsYsTxp6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797421016;
	b=Mu0OTPTgdA0OJ4C51oMODrHkXyVLjvLiCL6oZ7fr7T5VislUx47iGQDkNjy1xs2ODOreTV
	9I8HiMH0BbvA52v8afBmlsjBJEQV/LsVRs4xKxxAQG8juMeMrC/Mte2bv72c9gGvHYXymF
	NXwwhhqsZFhMKKry/Se7F9jCxIhQsN0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797421016;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EarAWAraWXOOAAbw5vqSqEzg7cgS4NatGIQ3VrSHci0=;
	b=Zsf2UjCbqVC98nonADzEPMkZgBM7dnZZWXlv/kxtqyQNkwEfigoGB6iBPlgHcFTZHI+q2J
	1MzNrqFNorFwF4c8WhF81+yzGfKrw1T1W5ULFJBTyYysdpFygwJB0wSMsEhqxEON0s9meS
	dGPVNtnV66RKVxy1GE4YHqc1/hDUcOc=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DsYsTxp6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of brauner@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9182260E7A;
	Wed, 16 Dec 2026 11:36:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 998A51F00936;
	Wed, 16 Dec 2026 11:36:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421014;
	bh=EarAWAraWXOOAAbw5vqSqEzg7cgS4NatGIQ3VrSHci0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DsYsTxp6mbpI7Rl3agz8NztL7kGJBVQJig/KgzA8OM0tmbXBU4tRKlkxpGUZH3/JH
	 PmaezbToEk7vZQAoUgyvpKYkwG/0YIrAeSSG0+NUIt7bPsTc1QFqYeH1YDzcweU5y+
	 FAunsnoitDFuHya6bERu5CRfxqM+w47CczpbxigADNX72tWV/tNhBXuo/Ydyba7v1c
	 bxMhD+Mci/9dI/cC5u2p7Sds5DyZvBu3N9HdEST57DJ0+hejXtQi+L17b6WgVjsM95
	 ouWjFlGMtnILiPOdEYX6o7Wd7Q4nTEQcF76swUV1gWwh1d4FsOWYlYXKUjxTqpzlKF
	 Pjo/oLk2+XIgA==
Date: Wed, 16 Dec 2026 12:36:48 +0100
From: Christian Brauner <brauner@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Amir Goldstein <amir73il@gmail.com>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, linux-nfs@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH 6/6] mm: move FMODE_RANDOM and FMODE_NOREUSE into f_ra
Message-ID: <20261216-schon-rangordnung-mitlaufen-10e3d11e62ae@brauner>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
 <20261214-work-fmode-cleanups-v1-6-5ca8e0129dc6@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214-work-fmode-cleanups-v1-6-5ca8e0129dc6@kernel.org>
X-Stat-Signature: j74skuumk8tuux4bpijtuespp9bk51hp
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1112A1C0015
X-HE-Tag: 1797421015-836425
X-HE-Meta: U2FsdGVkX1+zwEtSyfUDDb0FrU/anO9pFiTWx8wan+vTCvSJtwORu/OHVAveOsdg+f+Fq/0cTV9Ykc4QgY9V4KnzBOLxG8P/lA3pD7RqVOfYJrjvOpp2hPgdbxLPgQPrEnxmSh9KKYvOE6IgVp9aqqZw2PQpeLW2D3rptHG1Kt4FUVYvTyo3DEmXz3XoEn+lg16b7Ivt2FKjk8XpZLP8W4ynDj/a7f8aB/duMEDYXIroMbuKxX5BZZ5jzPUEBzArq+FoPiu6K1DuA9118fp/mNLZe8Vc8BmqUQTcFpqbAJsOpv/PD2rTWJUCpKbGud9RsOtVJZXQq4mWREWyG01qAYQiMxrRh4TAQHEiAttFRLZPn8QGbECxqWo3HVq2hqVLe9KW7TWErOlsfCU8gysxg1PqiMuWOWQ9rLhofO9t8dC0Fa1HC23/NlUW+umQ7DKuo0sbikjV+2XBJl0Bbegqa1gh0313Yes+uMUK2TNzmpNR4q6IY+9RsnNcDc3W6IFRSgoX5TE5OjPCYfLNbNB6axqTwMYJMyCJ0Ylottar/d1RJ5Nb70b1Nmc1pRlrBmqu8Rc8TxzQi5N3XCES0lFFumA++mfOiV+Lyxd6ti+JS8LHEDURN7YSzQDDYg+JqDGs616HFKO0zrmyMXpAkbKO6VO10+ZEF0njf1SVsKte7/4IxSS87sS3wBiBSbNWB1X6zTlHEF4imQdPZ2nkqLm1s3+e1eO5FcLhdoOrmWce5PU6ARdCGEBsh74+h+MJLvs4bL4zcs4nJP7kDCxzvBKGfIKsmfhvF9XiNFXroPKGaiVwBCzDksh8Bc7O2Nh//gNtlTrzsDUlNfAoKcv87tCHdJBeT2tGfyMfrS3ZvIN1qPIrrTy2xKhj8MQOySBA3sit5d8YC11w5HwOwvYTFIBZYO0DGInwXUcGQPdWlwbV7RUxN2UtDHHkgHlWsKzrcloFyrlIQRDBLgNzzoUPtEW
 SlbEscnM
 l34nd4P4hCHhyvxE65Iq8d2CXRv+gKfAsYKxubZVZ1RymBR02q/H6loiJQMhIAWnLP4bitG/e3nsAxanWKy32nrXxxm48CC4FzwHrQcwZe4Uc9zs9sUtNAK40cSRhApJ3kxcGfQS+13Wlo3q0c3wvQQHrl3GZHRcyUO0k/yqCm0FKFcQa53I4eQbGrZgkeZfM3G2AqvFIINE86rRkKTsUKbNwsSgSlR6EYrP0tQ0a/ymN3f3/DByq4eBANLUxj+UseVZSPAOHMe0wfvg7jfyd/OyoaZ8uBTMX7/wSV1AS1PQfWfE+H12gGPswj7hYCrqTF1pXrFdPS4+F/OrGpADV53yZ+uvHQhlVg/pbW+quPdmlRV4kTCU2woptwYoOyEVHN3/WxYN0L97FmWjQEaAL4LUOGZJnxiq3XpfRiyl1ro4ZJ+pw9U282FjSzdoeJxnI+3tAAMJ5yNnHRxFYhmeK3t4BfEfdJ40/5+xkRKYM9YY4HPBbG36rkHSVwxW8smqFVEJxcYitT1O0oIrrTmlozqqZw2cVw6Vr4XeD8GOh9BPdUlvXJY9sNfkYG2ODh79wXRczCST5HSmcRM1yD/iKhb1F88KsoMelxYZV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I performance tested this particular patch thoroughly and it regresses
things quite a bit:

│       row        │                    what runs                    │ f_ra (v1 6/6): faults / preads │
├──────────────────┼─────────────────────────────────────────────────┼────────────────────────────────┼
│ fx-8-8pread      │ 8 faulting + 8 pread threads, PROT_EXEC mapping │ −46% / −48%                    │
├──────────────────┼─────────────────────────────────────────────────┼────────────────────────────────┼
│ fr-8-8pread      │ same, PROT_READ mapping                         │ −44% / −46%                    │
├──────────────────┼─────────────────────────────────────────────────┼────────────────────────────────┼
│ fx-8-8pread-fa4k │ fault_around_bytes=4096                         │ −24% / −43%                    │
├──────────────────┼─────────────────────────────────────────────────┼────────────────────────────────┼
│ fr-8-8pread-fa4k │ same, PROT_READ                                 │ −24% / −50%                    │
├──────────────────┼─────────────────────────────────────────────────┼────────────────────────────────┼
│ fx-8-1pread      │ 8 faulting + 1 pread thread                     │ −10.5% / −25%                  │
├──────────────────┼─────────────────────────────────────────────────┼────────────────────────────────┼
│ fx-15-1pread     │ 15 faulting + 1 pread thread                    │ −11% (noise) / −23%            │

vma_has_recency() runs on every fault from lru_gen_enter_fault() and on
munmap/MADV_DONTNEED once per young folio. With the flag next to f_ref,
it reads the line that other threads write through f_ref and through
f_ra.prev_pos which every filemap_read() updates. Moving it around
doesn't really help either. So I think we should do what I had planned
for a while soon: add f_xmode into struct file that can be used for non
VFS FMODE_* flags for other _core_ consumers. I already had that work
for a while and performance wise it holds up.

So I'll drop 6/6.

