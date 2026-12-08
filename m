Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F5CF606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 14:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Gt7ppJE8;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=/fSmiaIC;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=hlWuXWw+;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=DBibBBSY
Received: by kanga.kvack.org (Postfix)
	id 2B28E6B00EF; Tue,  8 Dec 2026 09:36:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 23B886B05B0; Tue,  8 Dec 2026 09:36:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0DC346B05B1; Tue,  8 Dec 2026 09:36:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DE6C36B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 09:36:00 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 75EFFA8B53
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:36:00 +0000 (UTC)
X-FDA: 85521065280.07.ABD7CF0
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	by imf25.hostedemail.com (Postfix) with ESMTP id 1DC90A000B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:35:57 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=Gt7ppJE8;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="/fSmiaIC";
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=hlWuXWw+;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=DBibBBSY;
	spf=pass (imf25.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796740558;
	b=bXYamRxjq93KaCdD8jwZLDS76MzMDETpDu0hMkF+QeBG/1I1QevPZ+a8IYDX+DVzf37fIL
	fBPJPZU03vDO8XdLl68J0PLM01ocVay20ObYDcObOjTfDPrD6jgWOYsZ8gyRtjYPI8iCua
	giMEJckbsVKhEGnlgVUY1rCdhOrLI00=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796740558;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=yvEXtUX9rOXfwYOUHyqBLBLmYa63N1qXAT9Sxa3hx7Y=;
	b=f5OUZSZdNf1rIy8rSoCbVpy2diorJ0mRUCpISiCCXNT+AfsSLe8sjGVWSt/caUmgcQ4JEP
	npfjQf0ENjEl0SDGZoQJVjdhIsN4FEZo3clyU5Lhim9/aeOn6fJDVlZsSn/0haKF92yQah
	Qcl/Owr/+z/OBDaBBAEEeipkkRvFQqA=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=Gt7ppJE8;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="/fSmiaIC";
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=hlWuXWw+;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=DBibBBSY;
	spf=pass (imf25.hostedemail.com: domain of jack@suse.cz designates 195.135.223.130 as permitted sender) smtp.mailfrom=jack@suse.cz;
	dmarc=none
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 139022248E;
	Tue,  8 Dec 2026 14:35:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796740556; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yvEXtUX9rOXfwYOUHyqBLBLmYa63N1qXAT9Sxa3hx7Y=;
	b=Gt7ppJE8Xw3bgBfY2kjwd/fqX9VorwqZFuVw7a2D5ntHIK9x92kcqGkmn4iutfukbpSvbT
	tL/BzXgjNsFrJQ3UxnSuekGu4CYv+/4NXvLAW7iDp4GpyJucjz/4oc1n5qkSRug09lA4Kc
	0M1KpcTM4dJHfOglcOdEFtUWL33/Z9c=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796740556;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yvEXtUX9rOXfwYOUHyqBLBLmYa63N1qXAT9Sxa3hx7Y=;
	b=/fSmiaIClvhTl6np4Z4HHm/CRQ8UwRRmHA2ymhGyguNg4a/Rd0q7R1H8c/naHWLNSp70ct
	BOFhm6DtxkkQuWBQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796740555; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yvEXtUX9rOXfwYOUHyqBLBLmYa63N1qXAT9Sxa3hx7Y=;
	b=hlWuXWw+Z3X7eRSy0CFrWFheZQPKzaC4Zx2eeJ19Wwn4Mk5x1kpFQaNDjQtvZ4C6waWFrM
	EedtnpDgwzmwXo/IlBCLuoEJ76oqjxuX0NVj1d55fDX5AcpmHz74VZYC/tWvX19QiHrHEw
	i5tXH9KEaQ2o1yOpgu1m6+HEUAbcm98=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796740555;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=yvEXtUX9rOXfwYOUHyqBLBLmYa63N1qXAT9Sxa3hx7Y=;
	b=DBibBBSY6ZvDCbuSUNfB9Cm6LBanib4IDZnf+tC50lud//fCYGHXIsEard4waovp7mUd+b
	UbOrsIzOVRCkVGAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DC5C3134C6;
	Tue,  8 Dec 2026 14:35:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id OKueLcoVGGtdKwAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 08 Dec 2026 14:35:54 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 6D2E1C9E1E; Tue, 08 Dec 2026 15:35:54 +0100 (CET)
Date: Tue, 8 Dec 2026 15:35:54 +0100
From: Jan Kara <jack@suse.cz>
To: Jingyi Sun <1045704958@qq.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Jan Kara <jack@suse.cz>, 
	Matthew Wilcox <willy@infradead.org>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] mm/page-writeback: avoid 32-bit truncation of
 balanced_dirty_ratelimit
Message-ID: <tzy6bzuqdqrlfri7zl5lpfw23angd2tdofujkqmma5b4gerpga@5cik7qzwb5rn>
References: <tencent_8B77365D820A03A16DF87AB48716BB531C07@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_8B77365D820A03A16DF87AB48716BB531C07@qq.com>
X-Spam-Level: 
X-Rspamd-Action: no action
X-Spam-Score: -13.01
X-Rspam-User:
X-Rspamd-Queue-Id: 1DC90A000B
X-Rspamd-Server: rspam03
X-Stat-Signature: pjwdsrf5ezjeqn71qgkfnyaiym8mx3s8
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796740557-275203
X-HE-Meta: U2FsdGVkX1/zmBBzBoPwYmFp1TYlmSdigwp16SoEQsTU8eTQALxhxro2yUthv9hkDXOphup9/M+a11bVtRVRYiXYtCwi4X2oWphcMHMTGG1SxU7a/0l27tBXUyXdB/n3x6Ie3JuhkumQHH0beHWm5RzQmqalaOAMxuGV1ARgf0ks9Gzz1B8iT5Q72bXGZ9pSFwiJ7JFm1l4Gro4rk92QkM2ULQ3PrwHfjbH+2rrTmkqKmGG7msh/WpzCDxhxaupvCbL+oF96yca53Wr0Ohgpv67zFVoYZyswRvUz1t5lzB90WQF00fxRaU2kMKtZxHlj/PP2emsdBUYXJnVdMSyUD/XySpOt9M6cSzy1aGE7WrN+wjYCQE2o/goEH9y+/fj75eg6704erjqYa6KTgOFnI39ftfN8/EaT5dDS4R1RcoCuREeZnsFF7wVXRnQk6PwiwMYlvWl4Gg+i1xoLpLFiZ34Kf1s1RfshaxLtCz10BcbdIdcXMTI0QwjbNbEaHioX+rKN6oQrE6oAurdXww8rES6RHLFD8lTluo4OA/VgfC/n3VN2zv7H/SZwR1/otSeboGBGDMqDYcQsXV2i17GPmVSr0zDsQ5kKdwLLwfkn1J3NZnbpyO63ylDIvCiFF7cKa4tqb22hLZNgn2XQG1ejFLRzdobw4crTkLq9pssR/8A8OHNfRuR/1ica2Af33SvaAh8xoQ7k95YF6J68qOweKUxO+brq0oVb2fMOW2H9jIGbwNFcd6TJ4rYbSbJSKBl1OPKzaR1NgE232Jw1ncOdSfe1GAcdc60tKXWGOuIKszdclV/Tep/N2QdMzB464p7DfRF2uqamWQVWCcLk0u+iTieKH2ZEO3P3J+jqBjzM22NI0zTaYd/EVgXhGUPeTUSloOTjF6IU0qlCg+2UijrZle23EDvWx4iIu9xKXFLYjSu0HT1NJkTfOEf9p/Q9KpGGeq2dwqi2gNS4kkSOusc
 aeu/2TLa
 6McYzeI8dxU1Lwb8xtQ7ZpyfmfY7veS9Yrxg8SF4AXM9RQPNpKze+srR0eT2ybxKwihRntltN69kYPuzGOd4LzdICd6YeHxZeCAsDyKnJbT2f9H+9S6RF9BFi6aN/156Ms46gVWjhWPyzsSyKDACVEFhjo35XOxao0Q03xV6sZLVn+5JWOmOdhwKnI4rRuLe8Qfn8uq/YbV3Wi46bBTQFaqQQCOwGrZS6+GGZA8E88wQtWc52vOOm0YvV0CJ4pgheYdzh7pR7QK0QJZmow8n1PdfHSOyZ8sJFNPema4Fjbt/T+APEd1a7WxJl1UeCXSLYWA/fGTX/RqvykoMRubu5tiT8DFkaR8NNa1VubhqfMxyqzY8bRjnXLFrkQiOojE1IhLfmssR2tXfxNthFyEXU/nF8ih1PZltwzeIfgOYMM3us5lmx6IyCi13HU1gsVdmpFQxW8Z4xXdrnzEdkmV1X8ViNzp3F9SoFi4V37xCFkQkSzh53zJmt2O09vXJX7icHlUKHqiLKWz15k0zB/g3TIp8iQYdKAQF/FAkR
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun 06-12-26 19:38:00, Jingyi Sun wrote:
> In wb_update_dirty_ratelimit(), balanced_dirty_ratelimit is computed with
> div_u64() and then clamped to write_bw:
> 
> 	balanced_dirty_ratelimit = div_u64((u64)task_ratelimit * write_bw,
> 					   dirty_rate | 1);
> 	if (unlikely(balanced_dirty_ratelimit > write_bw))
> 		balanced_dirty_ratelimit = write_bw;
> 
> Because balanced_dirty_ratelimit is unsigned long, on 32-bit architectures
> the 64-bit quotient is silently truncated to 32 bits before the comparison
> against write_bw.
> 
> When write bandwidth is moderately high and dirty_rate is small during an
> estimation interval (e.g. dirty_rate == 0, making the divisor 1),
> (u64)task_ratelimit * write_bw can exceed 2^32 (starting around 181 MiB/s
> with pos_ratio == 2.0 or 256 MiB/s with pos_ratio == 1.0 on 4 KiB pages).
> If the truncated 32-bit result wraps below write_bw, it bypasses the clamp
> and stores an erroneously small value (or zero) in
> wb->balanced_dirty_ratelimit, distorting wb->dirty_ratelimit updates.
> 
> This was verified on QEMU ARM32 (virt, cortex-a15): with
> write_bw = 131072 pages/s (512 MiB/s), task_ratelimit = 131072, and
> dirty_rate = 0, balanced_dirty_ratelimit wrapped to 0 instead of being
> clamped to 131072; with write_bw = 200000 and task_ratelimit = 21475, it
> wrapped to 32704 instead of 200000.
> 
> Clamp the u64 quotient against write_bw with min_t(u64, ...) before
> assigning it to balanced_dirty_ratelimit.
> 
> Fixes: bdaac4902a82 ("writeback: balanced_rate cannot exceed write bandwidth")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>

The patch looks good and thanks Andrew for the improvements! Feel free to
add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  mm/page-writeback.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/mm/page-writeback.c b/mm/page-writeback.c
> index 0694ec4098f6..e43418af3c49 100644
> --- a/mm/page-writeback.c
> +++ b/mm/page-writeback.c
> @@ -1379,13 +1379,13 @@ static void wb_update_dirty_ratelimit(struct dirty_throttle_control *dtc,
>  	 * the dirty count meet the setpoint, but also where the slope of
>  	 * pos_ratio is most flat and hence task_ratelimit is least fluctuated.
>  	 */
> -	balanced_dirty_ratelimit = div_u64((u64)task_ratelimit * write_bw,
> -					   dirty_rate | 1);
>  	/*
>  	 * balanced_dirty_ratelimit ~= (write_bw / N) <= write_bw
>  	 */
> -	if (unlikely(balanced_dirty_ratelimit > write_bw))
> -		balanced_dirty_ratelimit = write_bw;
> +	balanced_dirty_ratelimit = min_t(u64,
> +					 div_u64((u64)task_ratelimit * write_bw,
> +						 dirty_rate | 1),
> +					 write_bw);
>  
>  	/*
>  	 * We could safely do this and return immediately:
> 
> base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR

