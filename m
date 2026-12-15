Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26BBE606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 01:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DO9Ab8BD
Received: by kanga.kvack.org (Postfix)
	id 01A446B05BC; Mon, 14 Dec 2026 20:32:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F1C846B05BD; Mon, 14 Dec 2026 20:31:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E32BF6B05C9; Mon, 14 Dec 2026 20:31:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A71A56B05BC
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 20:31:59 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2987E1A0D5D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:31:59 +0000 (UTC)
X-FDA: 85544491158.17.43A3830
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	by imf04.hostedemail.com (Postfix) with ESMTP id 2F16C40006
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:31:57 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DO9Ab8BD;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf04.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.208.173 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797298317;
	b=XgB4oSk3NWJUM2q+F9HlQfqMl6xWGFoC5WNqSx1MYb5ln9rRszdxiautq8A4nFzWF3nEWA
	0J24YBkBhe2WneKqb7ziqaS+NDsWJqn8WT6THL5mZR011H72EJ+Cav6iwI8M72eb74jA91
	ebHAufHY10IhNFG4tSUnAFwV1ipBMNQ=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797298317;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
	b=OGIysLRHjYFyQLrKibnOMH3ClPTfo7NQPkWPwnhlqRnayto0774QPCFmsytpYogFXZZv0T
	Eh/ldoDpJS+l0BDRaRIT66DonoA4FxypkM51PWKWSCalKRgN7qYUhs70F/RfDWDbtCYxGk
	+ME+DcODvKBPbK9q/xmQbxyW77ek/Qg=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=DO9Ab8BD;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf04.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.208.173 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b5feca18a3so275061fa.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 17:31:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797298315; cv=none;
        d=google.com; s=arc-20260327;
        b=FVXJld+kU1SPlxEnMBLdMsd9TxlIr+CkS0tVMchfSw+V93Fr1P+HNKtueru+ggewCh
         NqB9hV1QHcQb0gVWNH3zz30cBhLW2DnAGciZ+ZU0T4nmnm5qCOvYrSVUfJcxDgCmxuXV
         7qEPkpJ0rHA40JQf5RfucRqCMb2IShotOmQDZ3j2nHzehbio7d4BszisNnCrwXAzpBXT
         h0zRcNQ7e3AggTFXNYOwMghbkm1rgbNJJNMg53ZE948Rp+RJbrvsExT2YjjIK1+BiiVd
         k+ysaakzp3F/eyOXzV3G4IMXvtzp7ewkziC1TjXZVrhzc25S5XklKlU5pjqDEm3dkZnL
         vvGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
        fh=Dkt/gfdDzXQ6K5dWNuScJRxIV5yEnJsou5VAv6OWpgA=;
        b=Zt/u1DpmZNOfXCfLXyxrwwyOQWAmIBppC1RZLkKa/p5iaeoU5LK6e0jqmGGTuuR+o9
         rkhJNXGtsXV3PByfaY+Gqx7ALuPcrP7m63RiMpV5o/MRltTzlK7bG3w5WEi6fwQTlZu6
         vrJug9CbvFirEVd2+hdu5Ea5UvUWneu3h9iTu2E0xL6JPCaKThTLZ40in1mdQFTZ5hTs
         7mANJhxf6MLmjkOvih53IOY5EAeS0uH1SUeYMEZKq93dy2NDMXK768shducpRiKOfBuE
         kLcZID68Abch45qNpSSfjuSyMTwBewj6zjHJtK4MDGRLisv+ovBM36YpiUuN0xrTujYM
         NtcQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797298315; x=1797903115; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
        b=DO9Ab8BDBrSjmO/SoyswlAAxbPy+TEcNVAfIhaRqUKOvUt/uN/CGot+Wt0j8WlCs+w
         dSaaYfZrz9deYKh/71Cz0LhyDWwKaYcEYJ6+2Q5kayKERsfkRScLnl6WXqGdqQiefa16
         5Vypsuc1aQT5towvdCvACEFqpO/aeQpu8pd63NuGAUImIvOixuRmWzuv97ZPPDsr/Tgy
         vLlyE1XY48o7zXNYONv6SjXBF5QUfotXJ7P3XxyAvzQnd06C15kaXuZ/6/ISIz0WaaV9
         vTIquDEHNoyhowpu28kKLqhXWkWfTMgMJTEZoYtWVu1JRjxJeVRsw0pNqnMoVg6RhDxP
         RuHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298315; x=1797903115;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4+tqRszh5DR+IRKRTZTdqFWJM0DfrrNJwzYq6D4qrZw=;
        b=A8CwO028r8X8tKL0fRjuaRCyj13WP2pVY/sh39/yUd8vioMxmbB4etomyzGIBIl16E
         PMHlJn9L/tY7tyg0Px7sqid+ov9g6OvA0IV67Oobd5e+YRKPunomu/paVu6EiOLJK5Bx
         Sw3MaX6vExAN6bgrJx9ZT34SuT58ItH7wW/A3DfjTrK4OfDd40b5hVu+FRIOoGrlHIIJ
         syKmVQ8IqegFNdA4b9iaGoxZBnTFZDSs331HB3bf4FgcmqDAe2mpBvVaWL0Wd+tAa5Ut
         8juG21PD0eWPj+ctW4BbGWDJt+ofrH3Ah4P3NWOY4yj2md0M/smfchVPPlqRjSY9WAPK
         1DAg==
X-Forwarded-Encrypted: i=1; AL+hErGk/2ihlNIbPQrIb6zNN144p8H5i4TRtJrGhLfjlyJPpY7v9AjcJjnmzPcmCvKRAC3YtxepRlfmtQ==@kvack.org
X-Gm-Message-State: AB4q+uGX6EW1nk2y8hHY2v1L9FJJjCOJF8F52BD9ZVbwqwqPlbJrarol
	3c1TeXcbxaz7cvq/fQ60rGTEflmw8aUxU2jt8Gc6VBTaw1jfFKcYzBh5SVqbcZr1Z5wuOi6Td8v
	k1N6tVDF4BXtCxrlA/Y/HTfbaGun7rTA=
X-Gm-Gg: AZFdTZdCQYJPWqHCczdQwZgyAS+xgB87R31v1omV2sshl+a4hq9cGBwurMlRu/Gl45e
	lgiu7HY7vcjAFxIEW25KThci7PtHvy7FfC/fC/ZtLkWh6VhvsxJ6WLUmKZSvJPFLgXOV6rOlmna
	wfyySt2RVCP76yz8xIQs3T0h2m4JBXyMvP4tGyuH8SoG+FTSZ+PS0pX4A5yVk/ouY9HaJ0fBHZl
	/I5re+F45jj3Ry2WIhiM/NT6g+a41DO6cqzUyRYJkOg0adItDJzKcofuclPFJhJGk02XY+v+RU8
	bYJEWnXpCNAu0JxMjE7+pUvGZKzpP1rG7eWqfh7lCIHD+5TfH0EQGyK3CIG+3NEG9/4NRmelwVt
	ymeVxZ1LNhDPhepCrbsdf/nuJo6mi+dp9txioeA==
X-Received: by 2002:a05:6512:3095:b0:5c3:9015:772e with SMTP id
 2adb3069b0e04-5c53f0574f8mr238454e87.1.1797298315346; Mon, 14 Dec 2026
 17:31:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214022125.150073-1-surenb@google.com> <20261214022125.150073-2-surenb@google.com>
 <381ad59f-fe30-4889-8267-13d25af2d0fa@kernel.org>
In-Reply-To: <381ad59f-fe30-4889-8267-13d25af2d0fa@kernel.org>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Tue, 15 Dec 2026 09:31:43 +0800
X-Gm-Features: Aa3M54plAiferpeTGJtkio0UpF_LWJOZEWFjh-E--CHrI3KB3yRCWEg1JnHKtx4
Message-ID: <CAD0eUrYGm9KGx5j6wa2-phnp9TBNwrebnM7dVp8GD_i2Am-cSg@mail.gmail.com>
Subject: Re: [PATCH 1/4] mm/vma: do not drop the RCU read lock in vma_start_read()
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>, akpm@linux-foundation.org, ljs@kernel.org, 
	liam@infradead.org, vbabka@kernel.org, shakeel.butt@linux.dev, 
	pfalcato@suse.de, jannh@google.com, rppt@kernel.org, mhocko@suse.com, 
	baohua@kernel.org, wangzicheng@honor.com, ast@kernel.org, song@kernel.org, 
	jolsa@kernel.org, ihor.solodrai@linux.dev, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	yonghong.song@linux.dev, emil@etsalapatis.com, brauner@kernel.org, 
	jack@suse.cz, adobriyan@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org, 
	rdunlap@infradead.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 2F16C40006
X-Rspamd-Server: rspam03
X-Stat-Signature: zzwi38qawgdosxgqt8ptasw3pmebewkm
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797298317-710025
X-HE-Meta: U2FsdGVkX18H8XSozIDn/TQO+6h5SOCCWU7ZG/IJf/coSmrWEJ7I9wqBPWbHXZ9d0dDNXTT5rzUEL/X68Z3Y8DnwLQ8eEkQfu59U31wrY8VBFUGDBUAVUmlhyiiON59Z5vzb1rFZCB4Jk8ETihctmVOgC2Mfsc1ASHR87vom8SIBSx5W05j+gyq1FojvJqIXmJqNJ5/GJXNpeQ2uxpbu9UKgcqdK5I/zo74jzgdTC3V72Bo8J1M37Dap9rJwxE8NpCyRJLb076hL0bNN9XyP7Xi/7QhqCtKamPrOUDICtws30UOSV6uwWiaueL0/0Lg7MIjcmwsOgtM2NtfvfZMXfywbEibCMLxUxZXx+UUk+xigYxvyqJMpfFRO6dfChFUmj/suuXT9pqztiY8MtYL7HAijr8tcedolj+uTa7c0Yppj1B/d1f8Bf4KGJyTHKXp5mSqMa3UmjZsJBezgWAV/lFORD6FbLq3sBjTB8uUJjqhZzTpvZ00QwGmptd2Wkvjs/ZlovgD8WWcHCSecsKRNk/nvQKAY3VmeUNkpG6iocorr8L2EAFt44iinAmLnHTvC+gWF7pa3ZTfC4yqWIAVWT6siO+muKIaHd1GtjydiJOeuGSeohLWwOHJogLg/ZX4n0vp4QPECF0+M2VAX+cvbRuOOnfZvIqgmDAH4bBtLDD4RTOhoMomk9DxpsuA0uC6EaGB5Nm9Zctu0hIhFxgHZrqeKrLGw7aukNSrCPFIJT+ShoDcsnSNZHIT8Qd57ln/uDtnDAet4Qalp8ixqA5dndarRl7hM4GzYFPg1Plcx17FLZkDm61NnNacVV7wOxbtOLIZWzF4dX3llSqitSj7zbXTecEXQoVUeLWtlwUf/5WX/CDFfTTgwZ+X3PSu/jr1lSUotY8aEpE5BX6R3E40GICa40TxBq4uPySsu/hWqJfuCwcaYJcpew0+PNMRmQ8rO/0VDqkktGpHONbzvh1D
 7SqTyFbN
 H162slVMcDiiSN0vDkcnBFNXEIJhH2nY9EvwekCJ+uSpUzoqnFZwrVrLFKkq7nnbx1Z6Kp7aRzlZlJkdBdZ9NU3cIZDz6JptVUvKM737uBA0n/mtI2HfwJOhrg5zr+i8gKj5TfUHXW7fPTbuqygxv9imBf57UizmLfULan9RVxADP7JTXdhJokHbnzBsoVhD8SIWaeqqBHdXJ3J6ndhVy/4i6a6YV+g5dm2a4dx++zVI/2lZQmMqT1qqQCAirj3vZsHkFCG+HlMDhZrUG9reH5OS4++WY8HhCJG2o2UnhS5ffj8TzlK0w9KcovD4qFTsp4wzPfeMkEUXzQpL7H6xz+6N5SFBv6e4wwBkwiRc+fGlBA1z/BmZVf2OOTemMplfY4uXakt6HGFgd7z33iwBxn4Nt6fLnqRjTE/wtkpsqIHZ3scIImFyiKkuvvXpAd9f3KNhWYLI8nkm4inYKe+q4qNOuIL8SvBRW6uZYFDDLYukvFRKhrWB2DnLUMN22pGUYYQHpdneB5n20/tHtDTWPZv8bxNISPzrSomidqe6dvmClUKSyI0SC2FkN1ts5E6SLtQxyrPwhmRN/Hhn51OcdBjZfxeQ+b5eykJc97LzefPiaZt6GXT4i0+95QhOeKOFfk5MpYWX0wczzx3oseg2aSI7ovUdNlL2jSLGw0QlRI2qqZmRL2Xeunq7ya8s5jvf9Of4lIVKpgEZtlL6tLbwJsn3l+6jqn2xHWzm/rRdOqOuyYn5cO+8CtuEGGThk+XNWvVImHWTQAyBft7Szj6yXnxmK+/roatJu3FFS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:37=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 12/14/26 03:21, Suren Baghdasaryan wrote:
> > vma_start_read() must be called with the RCU read lock held, but it
> > releases that lock if it fails to lock the VMA. Callers therefore
> > have to track whether they are still inside an RCU read-side critical
> > section depending on the return value, and the two callers compensate
> > in different ways: lock_vma_under_rcu() drops the RCU lock only on
> > success, while lock_next_vma() has to re-acquire it before retrying a
> > detached VMA.
> >
> > The RCU lock was dropped on failure by commit 0b16f8bed19c ("mm: change
> > vma_start_read() to drop RCU lock on failure") because mmdrop() had to =
be
> > called outside of the RCU read-side critical section. In the current
> > code, the mm is dropped via mmdrop_async(), so this is no longer needed=
.
> >
> > Make vma_start_read() always keep the RCU read lock locked. This makes
> > the locking simpler. Simplify its users.
> >
> > No functional change intended.
> >
> > Signed-off-by: Suren Baghdasaryan <surenb@google.com>
> > ---
>
> Acked-by: David Hildenbrand (Arm) <david@kernel.org>
>
> --
> Cheers,
>
> David

LGTM.

Reviewed-by: Chuanhua Han <hanchuanhua@xiaomi.com>


--
Thanks,
Chuanhua

