Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3199606A32C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=v7Kyz/V5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PhP4P+pV
Received: by kanga.kvack.org (Postfix)
	id AC6466B00EF; Thu, 17 Dec 2026 07:02:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A77086B05B1; Thu, 17 Dec 2026 07:02:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9648A6B05B2; Thu, 17 Dec 2026 07:02:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 70D996B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:02:11 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E1B961402E2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:02:10 +0000 (UTC)
X-FDA: 85553336820.25.7701AEE
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	by imf16.hostedemail.com (Postfix) with ESMTP id 19C97180010
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:02:08 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b="v7Kyz/V5";
	dkim=pass header.d=linutronix.de header.s=2020e header.b=PhP4P+pV;
	spf=pass (imf16.hostedemail.com: domain of bigeasy@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=bigeasy@linutronix.de;
	dmarc=pass (policy=none) header.from=linutronix.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797508929;
	b=z1Lzj0OWVw5QcUR6+uywsPk9DL4QhvEIJPJutxFGGDnsDaVXJRZZa8ytne0Meo0W4/HaRQ
	1QOgHFZ3Wz/y8bfv12lIYP/uPoNduTbKelmA9vLtdSdNrqWUtzcy6E7fi64TQtOYWFaJQY
	tf5d0MZhpmB/rGdDyVrFVyISF33Rygc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797508929;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ppKH1p486V6f9K7NWfWBDcCQKDgTI6xTZStex7HjUdk=;
	b=TLBh7gjneAOe66y97esll/bhvZzED7c47HSLbKvvtINf7YBR+FXFBj2b0LLWp7gxwdT/ZF
	GzhvBa0WcLWTXl0igsLy6xNClGdvKLlkds/Aylah2rhXbLdxWxm5Ze2k0rUgNfH/fCa+g1
	qhfmVVt2mnexsEmD03yz4RNamEX+5VI=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linutronix.de header.s=2020 header.b="v7Kyz/V5";
	dkim=pass header.d=linutronix.de header.s=2020e header.b=PhP4P+pV;
	spf=pass (imf16.hostedemail.com: domain of bigeasy@linutronix.de designates 193.142.43.55 as permitted sender) smtp.mailfrom=bigeasy@linutronix.de;
	dmarc=pass (policy=none) header.from=linutronix.de
Date: Thu, 17 Dec 2026 13:02:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797508925;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ppKH1p486V6f9K7NWfWBDcCQKDgTI6xTZStex7HjUdk=;
	b=v7Kyz/V5pRbeNwk2fsV2amyFoj3X9NM+hTyG2xyELqRL2lHoXokPM0WU9SY5nEJ6fS6WTS
	NOGa9Ltmeuqh2zt+xkepyy3w6NTT1CyqseWAcm7UPK9J0L7VxdVYB1TRC3XCpQZ9Rcy3qg
	6Nm335VqEH7Qyi+/Ty1qla6RfXYjyx3tMUJJIXA0+qz8bq00quBP/+1Hlmhvn8L22pump4
	yrgUFr1uMELnI3r8x4NNgXvmCoG7+A+17dOxlAjDPZAPXrLFDI71erGN2uBLCkIg8RqbKa
	rKPipWDWdDUDKQIDIfC3EPIADO/5I0bSB+CC2pCSwoWIS0SiDZzt7Sj9cO/6OA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797508925;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ppKH1p486V6f9K7NWfWBDcCQKDgTI6xTZStex7HjUdk=;
	b=PhP4P+pVmj0mtozTjzlyk5ufqAYXS12LoAHXO4K3qebX7LazohsAnEIgcw1k88R+a/fs2L
	WW5ecn0UT487cVCg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Christian Brauner <brauner@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>,
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org, linux-mm@kvack.org,
	linux-rt-devel@lists.linux.dev,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked
 locks
Message-ID: <20261217120203.TVg4xz6O@linutronix.de>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
 <20261214-relikt-mahlt-entzug-3b9aa0297eaf@brauner>
 <CAHk-=whAPMSs+1E=q4YWuek9JNNgh-ECNT3uV_dve9BuKetqaA@mail.gmail.com>
 <20261214-privat-gepard-beunruhigen-2b625f5924da@brauner>
 <CAHk-=whxFoJnzA8hTBxYnJ6DAQFz65JjunYQQe1r-rCTyJQzcg@mail.gmail.com>
 <20261215-viermal-tonfolgen-wertbrief-c74089a9b28a@brauner>
 <CAHk-=wiga0c0GSkx4ZEGN86BT=aE-83K9Pyy+u-==MavJuhPtQ@mail.gmail.com>
 <20261215-degradieren-barrikaden-beflissen-1e23cab20140@brauner>
 <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216-verbal-kakao-unbefangen-d31537778a62@brauner>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 19C97180010
X-Stat-Signature: m5j8uxjsofbn7sns7z66331ftgoprkzy
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797508928-979711
X-HE-Meta: U2FsdGVkX1+cpxb2s1499z90+jjAO1ZHFVhoKmJcYfjGCvgOtLw4NLwE3ZpbZ1sO7PQbYqbXXewQxbbi7kFSlwakX9VZ/dq7gcEsyMMKGPjH7brW8jJ8rO8tSpIMofvjYPsPGmX5ihQQI5ZmwQFEXLjzmjl0f3G4/BRSA5TKP7exeNpO3oqdTgZwrWAp7ZSSRTokgxQS9Qn+PXKmL8DeKwYiVHfd4dMVXQQWaeoz8Y7TOej4vt2xqNDBb4MB4zyZkIHWfeAAyhkTLRDM+WbC5KcNbRY3Z1hiQSJR6xI6go4+eenUepVIcysErbnGrav6bHRqfLUr2lDEuKCwmQMZwjtxqPCUP/Qe0jnLCjlfV7h/G5Q8tAyDjJ0FNdTb3Tk+cBKzpiuGBykNny15+PNsyMgbNbg6uA/MqzEYim4OnaISEDpmL6+zfIbPUyuKgEjg4oVKMoESRTnw1DnY5PghxNjtQjgELZktlDf+4xiT+MWyHijoRcCtPgEmdgggKaSkW9bDNnxKC36ge/ww+bKaKVIvlILxXP41mfljTvup6M+gKIGQPNZHuF9G4F9JLQ/VBB0ox7Rr0Jj5NBuKyd+XOBgWnLll9f4IFc9P04pptsehgSXlUnGR9HqY4QegNpjgjUskVKgeWHl4Kx2VnWkMGid7bXs4+ZcoO7GQFLasFuZ+1vz73b6x+nkoCMjvKRSDynN2rNbkfzgiko6ZMvr3Y5GvHpRvvG07LOIUQ7TNBWZmoP5ktc9eSYmEHGjG4E1QQvlaQDox/sAYikXdd1SGSZ6lp9mMfTJ2TVNDQGkOsfPV/CxP56vCbv0aHiPUUgjEBYjtv0HNL2K4aQ7Hd+mCD72I6t72QIWuqFkuFh2bx1CYoeWx8SFhSnRMbcuWQhTft1GXLVn5nu9H60M9fzIAAVXNtvlu7rNdF+WyZ/2s5ylg9v5hGo6x9SZBCmsi7stX/dKxAtjQsM2UflOjKB8
 WzhxzU/L
 DCwUHNntgBK+V2HSti9WT6++A236CFjNgi+RpV0mCVK76xIVYGkt3PvE3EFHFEqXE+kKEyFuIZZiRIabHcp/o72zSEaKZEcbbf1HcUGARbbX56unwyRDjtWHg+MQmZtJtwCacWzFsL9932GpB9jtUmslJtW1x3wiT8PyM70NF4pQEZUcEvaIZJa271xHuSyibMJ/BNjVnput6au1Xf2Lc7sBlpUQOzoW69CLCslhfByg0yUVK5yKViWg8b/PC5jsXA7TH/lyPbcUQmioLMoUqJlQ22wN5ZgVP5nECt4wOpfMyP1k11hmh5/L/2Cj19H7PFE6+SyY3Bk4qA6TDT9OUjaiHU0ot0wcQU23Y
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-16 17:07:32 [+0100], Christian Brauner wrote:
> Fwiw, I've PoCed another approach that allows us to catch this at
> compile time using clang 23's context analysis. It's quite obviously
> limited to one compiler right now and a rather new one at that but it
> does catch it during compilation which I find quite appealing. I guess
> we could also do this via the script though.

I was about to suggest this while started to read the thread but you did
already. I take this as we don't proceed the lockep approach any
further.
While context analysis is clang only it is a bit better than what sparse
did and generally the preferred way.
That lockdep suggestion would be probably limited to architectures
supporting PREEMPT_RT (due to PROVE_RAW_LOCK_NESTING) while this
(context analysis) does not have this limitation.

Sebastian

