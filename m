Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 622DA606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 09:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FTbU2I4t
Received: by kanga.kvack.org (Postfix)
	id A11136B05B2; Tue, 15 Dec 2026 04:18:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 972EB6B05B3; Tue, 15 Dec 2026 04:18:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 814ED6B05B5; Tue, 15 Dec 2026 04:18:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CE1C56B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:18:49 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 574C1A8F11
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:18:49 +0000 (UTC)
X-FDA: 85545667578.21.E6B95E9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf20.hostedemail.com (Postfix) with ESMTP id A58641C0015
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:18:47 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FTbU2I4t;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797326327;
	b=ImuvEkAQBPHwvlhTF9I3zT4AAMTJQR314xqCthPYF6is1mgzdDaumt2i7UDkkZHornl/5R
	rizzNVazuXv4dYntIZyJpYNzW58Gpse3a+eLffoYew9QU4Cz4AoS7wYpusGWblKd0TfRAQ
	UM5/4S1Q5cxgGIi0rznjwk/fhWMOfQg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797326327;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O96CtUjmpeIE3J+v5Ly6hxrPQH1fTQKBB0H/T7GVd/I=;
	b=UnzUKf2tAhTrMcIoDvxiXC6gkoZfI2EH4L9NTLAO6R5NluIyHMxwh3Ofkdk2d+48xL7lWu
	3zmQJ3T4azpz845m8FYwf1MN8BAuevGtDrr/K9pyW3uaguF6/JLtGIUB+Ahp75S+yqfay2
	GO6z0bPc3mh+wQUBLG8vZloW80rnuU8=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FTbU2I4t;
	spf=pass (imf20.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 04C464436C;
	Tue, 15 Dec 2026 09:18:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 747A41F00936;
	Tue, 15 Dec 2026 09:18:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326326;
	bh=O96CtUjmpeIE3J+v5Ly6hxrPQH1fTQKBB0H/T7GVd/I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FTbU2I4tIIpsYZ5tOgIynMMoOGZdx6XutcCEFPEQii0SqW0T2RSL2OX3/EwO2tEf1
	 5hc4zvMuVPmlDMPBMs0oM91hmz3U16/gO0vyNd/JaH6axKfIPD8V8vXnCRdxeZZzM6
	 +q1ZVZJyKyadCLwOXDGmc3TPDD3ubt1fPmBNI9vOEXMWc+smkweAc2PXWxIIMd05Ho
	 f54G4xdUkAxdhhQRU4yoYnj7hxBO+TMDbFYR5YeHziW+zNh/kMZZJKu/dPd+dllRvK
	 X66dOuSsDAZqktlCjybuhq82liXXl6q8YTRK3X8rlySpZG2yD27uhMNP9MUWl4nclN
	 QcvuvYx540DVw==
Message-ID: <sashiko-outbox-270290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] mm: move FMODE_RANDOM and FMODE_NOREUSE into f_ra
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Christoph Hellwig" <hch@lst.de>, "Jan Kara" <jack@suse.cz>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Amir Goldstein" <amir73il@gmail.com>, "Jeff
 Layton" <jlayton@kernel.org>, "Chuck Lever" <cel@kernel.org>, linux-mm@kvack.org, "Linus
 Torvalds" <torvalds@linux-foundation.org>, "Anna Schumaker" <anna@kernel.org>
In-Reply-To: <20261214-work-fmode-cleanups-v1-6-5ca8e0129dc6@kernel.org>
References: <20261214-work-fmode-cleanups-v1-0-5ca8e0129dc6@kernel.org>
 <20261214-work-fmode-cleanups-v1-6-5ca8e0129dc6@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 09:18:46 +0000
X-Stat-Signature: pseohhco8wmfuy9u5gq1sz8asztgxezy
X-Rspam-User:
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: A58641C0015
X-Rspamd-Server: rspam01
X-HE-Tag: 1797326327-659506
X-HE-Meta: U2FsdGVkX194bs9n4AkX/uvc2Hn2gwBUrchRt3zd3aW8dEPR8U18LikIMNdvtYVuMx7dyiyAQW2+DtMt5H8u6bceGHc5ZJTjd/tBkwh+pFD4sZiRzys9yuPEsaDKAR9Bo3Cm1lwoZ/qKNIQZ5IVg95JSx8X5QvFzkU6Cekotvv49cmckr3D3WHiZ1odqCJZpU0XgHUNftoCe44tKpAAoZFPTTE5pJurxhUHefW0WiGFtztgNdVDVvhPf89WuhAE5TwcAUZPlBeuPJDmZHnId10nviVZiY+OqKP4ZE+fD+qnYehcUwHqBWpgzCvE8qJz8T/HHN/rOM4xqiEmOfJH0JLUm3CmWWGGexm4w5TqH/TyDQGcvPk+TCjdQcPzUV3+VZO1QB8wLoCLtx2bn/At9CDDyInGXR3YZWX/c8O2RdOCHeOv5z80G0Mr8Vq4+FoWAiEvI180cSaQ91Ta7ILJf5C/sNAz1EPmYcrCJwrHdIht3j3R4ueXUcYxBFq1cqdztnYAVMhCIgtanJDOV8+esa162I1YpnkOOrfn00OYiI2hhPEXT8fzRNay55GJSSEr5wBHmtL8e0+liXrqKdRAJSZiweeflhmxtBDRLtjNz4CXwhZuBACnCZyq3NJN/3+ZKtzRiW3Ea84qQVOy6tq16ogjc7H2revEh6DTn45EFmmFpdUOBqAW07ujGl5sD+weS92rLMSfZkJnHXRoGfuVGM91D2no0T1JNl6mVJzfOVq76rh2Y6l9VPa+VHUyFOssiD2jLmWd4GY5Sn7yh/cepHPKgEFdh72YtfZq/ztoXRPMFj+HL4bMgkPVDC1CJAeEufHSfcoBhlqW0scRbF64Dd2EmFm2g+nvHWkqeihvyKJXomQ6B/4C8aYQlgijdDomc5Sl8P8KOM3VEYvDbocrsL+0Iq6dP/laJSgof8jhKdhAkNSgoSQi/7FD1Q2qobgPvzpydZos0J3qk09NFTDU
 rJ6uCo5r
 wGIMGL7oYqU7dUFD/6as/WD/YahgOznB5qCU/01z1/6Jd+rcjwMzOIigUet4iMmURx1uIF2IGrLlOEvGp3gNw1FtgdTRThFwz9bdgzf4kDXA2Me2bcJFVZ+fAdvh1CDq1O+bxrXQ7NZU+tWQHcb9LE+EWpn38zUa2pT5d60+wL5Nle1KO4YoyyzfCnXNvfI1GspGRJ1EEw+wvXLfd7ZLfs4m1yO9SuMlFK0keOcjUWtIhJcVbG/Ix3HKFbXsb5vdBp9NI9IIzukY9UcRKE48zuGnzc/Nl9MHjp7ExVcPkLkoHmmX+H3I1ylH7SsF9VctAblmEz4G2c3KSoT0RinRZpnAnzKf58pai52+cCMu5RSGnxD/JV1DIYpKecSQ540dJudzFg9+rzRJVeMQ5rpYr66ZbNkl+gOyL0bgXB/JFOGfYGtNaoYICNg8ho+Ip+mRfeR99E2E9HpcKOwBcYbOEEBaxnxdlFraQf2i4tTCHn6SU7J9NzlOVbq+cbJOZZYm4hO0il9FJXJhckY4tXndmDAxzPI3rAoRxuQwXQiyP4509hDlUxJrZsq9xOfUKC2auAdEPRaPqXqmmg3quVb4JaQWc7S5zbxDPLfbvgwN7d9KcHp17vJ9xzaECEGz5eAFQiKld+JDdlLlDNPalUT3EhYHoIGotkYWaioUEWrBMQxnBtZiF1IHrp9bQ6HMvDrRZ2NqXdWUrFivagrWcMwcriSwSUUEWAi774ZzRkZImWs9cJQSKXCzBUknajbccBJneE1ke6YlgtTysLF2mgb7JEDZeD+qOjMbyCYIYAhaJyUOwfJ2262xaon2CGbsZLz0j1Q8B
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: cacheline false sharing in vma_has_recency() via
  file->f_ra.flags
--

commit 72c6e742dabec324c8d8ecba711576c8b5b87688
Author: Christian Brauner <brauner@kernel.org>

mm: move FMODE_RANDOM and FMODE_NOREUSE into f_ra

This commit moves FMODE_RANDOM and FMODE_NOREUSE from struct file's
f_mode into a new u8 flags field in struct file_ra_state, shrinking
order from unsigned short to u8 to keep the struct sizes unchanged.

[ ... ]

> diff --git a/include/linux/mm_inline.h b/include/linux/mm_inline.h
> index ab69b9930893f..a58566f2ef49e 100644
> --- a/include/linux/mm_inline.h
> +++ b/include/linux/mm_inline.h
> @@ -660,7 +660,7 @@ static inline bool vma_has_recency(const struct vm_ar=
ea_struct *vma)
>  	if (vma->vm_flags & (VM_SEQ_READ | VM_RAND_READ))
>  		return false;
> =20
> -	if (vma->vm_file && (vma->vm_file->f_mode & FMODE_NOREUSE))
> +	if (vma->vm_file && (vma->vm_file->f_ra.flags & FILE_RA_NOREUSE))
>  		return false;
> =20
>  	return true;

[Severity: Medium]
Can reading vma->vm_file->f_ra.flags here reintroduce cacheline false
sharing with f_ref on hot page-fault and unmap paths?

f_mode sits in read-mostly cacheline 0 of struct file, whereas f_ra.flags
is in cacheline 2 next to f_ref and frequently written f_ra fields.
Commit e249056c91a2 ("fs: place f_ref to 3rd cache line in struct file to
resolve false sharing") specifically separated f_ref from f_mode.

vma_has_recency() runs on every file-backed fault via handle_mm_fault() ->
lru_gen_enter_fault() under CONFIG_LRU_GEN, and in zap_present_folio_ptes()
on unmap, which do not otherwise touch cacheline 2.  Concurrent f_ref or
f_ra.prev_pos updates on a shared file will bounce that line across CPUs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-work-fmode=
-cleanups-v1-0-5ca8e0129dc6@kernel.org?part=3D6

