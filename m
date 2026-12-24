Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9BA76606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 02:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFVRPKsz
Received: by kanga.kvack.org (Postfix)
	id 8D7686B00EF; Wed, 23 Dec 2026 21:29:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 887A16B05B0; Wed, 23 Dec 2026 21:29:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 776616B05B2; Wed, 23 Dec 2026 21:29:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 44A536B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 21:29:56 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4B755409E6
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 02:29:56 +0000 (UTC)
X-FDA: 85577296392.20.45AFAD8
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	by imf06.hostedemail.com (Postfix) with ESMTP id 586E2180002
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 02:29:54 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KFVRPKsz;
	spf=pass (imf06.hostedemail.com: domain of pavee.zheng@gmail.com designates 74.125.227.129 as permitted sender) smtp.mailfrom=pavee.zheng@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798079394;
	b=QxO2t6TPDhmUekuLrKigkTa6tSt3Mp95iQbKmA4vO+vuJWvxdd/+Cd6xV/oU3R4b/PgYfs
	49vEbapwWjvCUY75IW4MvDY/POYdS89DFzepaHgASD/XEec3cLDiuclo9PGVEfpn3TNaaj
	BImhuNLQFQlGQqAQLr0yavIakz3RzX4=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798079394;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l2Fa1MtiUrYmhNDiPPMA2eNw41o05Bz/KwgH/LL+Yzw=;
	b=QSfKpi2URZOns2ITLgWzTLidyLt1BZZNaSXrSDMmy0CH6sKhmlTOvnAz6pLgE/i0PbHeVC
	yaO+Wvi2gn/RcCx3IYTjpzPAowBg5FKXbURU5SlqbXYmjMYMMWJFZZ77NtBa02Gx2loMZF
	TkPonJ71jxexoHst316RgxNdapR5JkM=
ARC-Authentication-Results: i=2;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=KFVRPKsz;
	spf=pass (imf06.hostedemail.com: domain of pavee.zheng@gmail.com designates 74.125.227.129 as permitted sender) smtp.mailfrom=pavee.zheng@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2f7779e325dso1583905ad.0
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 18:29:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798079393; cv=none;
        d=google.com; s=arc-20260327;
        b=YgfPTvOyGvOgSOOHXTsWYwktMQB3B8MgvqmIXXUSjMpZVKMuWNw/1o9yA9YTAlYSe3
         YHKr7JRV4BJwJOCJcakUk01w1JcKENMo3twfKhOMJwtlMe2hIrfmHWEcY7/SHOd0LfbD
         WHR7pmAYzAJ53d2g/CTORkmx8wOkcDdAhZggHPbooMtaZ9hIY6yTJPwcJJNd0/qw00ij
         7xHD4R7NA7SYoYP0LJVjRkRpSfDVSjSRRacFIuOgh6nu2BIFZpumLTUF3i+A+enhFTwj
         R9IkbnzMjQIJMpHs+l9UQzjSBj+74/u0ZVCLgL+rBUJQH9jYVqvrDINeeP21oDcM4kUC
         Ee2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l2Fa1MtiUrYmhNDiPPMA2eNw41o05Bz/KwgH/LL+Yzw=;
        fh=3ie4+bmTj87SLW5s53RYdjENreUhQTBa6dyZ2UmA5bU=;
        b=os0eMlwMKBHJ14lx85nX1OUD9gPFkJkPGcaGBxdB0foT6zPQpNlZn/uhGHD0g9cCQQ
         XAqjuNuFQYePBQNI7ftaTVX091eXTWiwYESSVHJRgDiF5v8onzV5xVPfLfuJ7MnTLh9Z
         Y1KXX3FlQAiknf0yjaAH6Xthgir3mY1WcR10u0P8sciWjuUYXKKHyFvxBlN8EWZEXAUj
         tfF4j/W2K6s8+5KUbHdA1zk3960//fXNzt94D+zVfG0C2soGbTnTSyFQbceyDF0+TFJu
         BYLC2CUN84500sauBiUdlW1E28v0ctOwsfWDxLvCJajibGUI4O6w3WJz6OoWYwcyk3WC
         C8Fw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798079393; x=1798684193; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l2Fa1MtiUrYmhNDiPPMA2eNw41o05Bz/KwgH/LL+Yzw=;
        b=KFVRPKszQWrxqjRFOiEDIxo5IFt8GbxFp6NXGwC4Af8Xy7PBPpQ3E0z4sUmrh/NJjc
         MmR2adNMRYzBpcUERw4raQ+wAIMaXlAg1NSP9b3LUFxvXYCFMbNIz1AE0NSj4Yl2XEa2
         atoNFHLFbRVPVYw9hLu22Uh3DexrNbpZpeZB6/xdoIQoWyhTnECEIMpmOXDBowFf6nEo
         /53vSQtcC+s46p6vS729ugYawaZFejqnHH1lQp4opx1AtwUGAs+iCJa4CEFkZsfR9yBg
         kyZGVVMICb+qJokGydDevnHTMJpxLuIybGPFn7GhepHOBuIo2OOHiRvH7m+fBeaZFzDF
         8XlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798079393; x=1798684193;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l2Fa1MtiUrYmhNDiPPMA2eNw41o05Bz/KwgH/LL+Yzw=;
        b=c+Ze7IJw2f5je+jZCjoYXnwwyU7BdOYSjIfw43ZxOyJkdNRrcPrWWGXcVC0AN/JqHU
         tr49AfVE21w2J0N9ORfmM1tBnt6QoV0KDVZ1kILEERkfNfV1b6dcRZWgtu2UaTfjKVrL
         Ss+idIej/czK7VRh7u5e/25Zgw6681s1T/dvudJGhA6DS9w6tmRMMkwOt2KJ5/wZ6mLf
         OjZ5Cj1CtRlpjEuMJTgpdb9XhZkgfyYPHOnyFF1uzWYXzjTFT/n+62PlcTZjBPz/hPu5
         GA6t08XP7+jKwD+InbvR+UnV0dJ/hS9E7p0njeVg1VBF6PY2xAXlJGUJZKIp9632TkvL
         qupQ==
X-Forwarded-Encrypted: i=1; AL+hErG4ZGE2h0FEFGjyr39MMcrsQYt6xOkcieR+c/vp26ClW4Ki29phnXvUvpLhvfW7flSlgRqBEFrxqA==@kvack.org
X-Gm-Message-State: AB4q+uH4xXKsDXSStZGp1VacLAeHX+ovNGRBiD/FOccZN1nQjXEW27y9
	NOBOObhgLK2QLVgt5LQS8kjgGy+8KDJVzNQdR6MyG3wL+zW3RGN+b9DkSNwz2zMkSkP8xuoz8/8
	yHb4SRhmfc4yW7WW43A/CyJ+fJc3ay0I=
X-Gm-Gg: AZFdTZf0xqqgIuPIMUPIsIhPCw87+bbrFCGRQ/I+JUDz1W5nB+sNewnx/0KUOiB74Ku
	xVhuo+ifd410f5PQDbbK2xAixmKer1y0fEYfgqBF11+coMV2TuRZxr0qGog76VsRty4aqOUipjQ
	YUkaRhUkEnBBIqhMP8+DlizPm1O3p0s3r3UFhldb/I0ce88G03KIFnQuwQ1H2Z9qDb5ywpnbvLc
	5yzpRJs6vzjrskhcez0rKAOPHVfU8mM8a+l5KiOvwMQa16EBWmakxAAv7+h3mKNK/IlR4WlITSz
	RAbAd4a7OhZwbOBAstrlhET+bKSUrwJdXPEIJgfg1wv9Oj1Z6yHch/67vtKaYluof5DdXGWO8Fs
	K8+zzNnJzOwlmGaVsNrVe+cb3b6QoDJdFDyBlFL1K15uKmoZeHVNl3pnmutRXuFqi2MLh35tBiQ
	==
X-Received: by 2002:a17:903:9cc:b0:2f7:5605:4f10 with SMTP id
 d9443c01a7336-2f772373befmr76088895ad.57.1798079393008; Wed, 23 Dec 2026
 18:29:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217-patch-fix-mm-migrate-device-compound-mismatch-v1-1-c1782910e1e7@gmail.com>
 <aykPgdxMDR4lCsHL@raptor>
In-Reply-To: <aykPgdxMDR4lCsHL@raptor>
From: Pavee <pavee.zheng@gmail.com>
Date: Thu, 24 Dec 2026 10:29:41 +0800
X-Gm-Features: Aa3M54q_siG5DS8y06uvhg7_u7C4raCpvfmMZJeVEWYGTln3G9xK9e-9cx4FGZA
Message-ID: <CA+razEP3c3WyBoLzBSEWtCaX1WAkWmQ7YCnHkLVbSRhWZ4FOEw@mail.gmail.com>
Subject: Re: [PATCH] mm/migrate_device: skip migration when dst is compound
 and src is not
To: Alexandru Elisei <alexandru.elisei@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Alistair Popple <apopple@nvidia.com>, Balbir Singh <balbirs@nvidia.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Matthew Brost <matthew.brost@intel.com>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 586E2180002
X-Stat-Signature: thq49x4q7oxnc4sk8ix8tgg4849ttcym
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798079394-636035
X-HE-Meta: U2FsdGVkX19ranca4pMS9mwb+TjAP/GZhtLnBVCZ7Q8Fb/aHCrs7vGQsKfdDkW7ZfbicZSyTxTcLTFU1MTr1SzMLMcyQB4tO3CZwOR0RGablOZ0c6+x9WvWZMuK/oxrzPnBpivERya0sTC5Qr1ns4q400yBsqSoMFEFI1jOhliB/nKTmEz15nmN2P05cp5ech7QKd7twYZueLja80bdAQ4R9Co/ZwZ301K3ys1JFc5yoUA7Pl5fB/fGcj4FAIEmW95ubCjCb49eJExz5Qo/msarc0MChOyBWw9sn3E0W6RkvQQKHv+DF2p0FBMdCUHmlwvbUVM20pm4FxXErh3M5CXOMOcnF6bRHVxPnYneqedAgA89y5SzB5NR+GYrlUUERDWR3dapd/rVl410rx+WLRWpT8e6GYfLICy14FrXXN1XHRODYWgIDhrhEA3Flcsca+uCvEKrWaHcnHVmhW5rYmv5HYaMJwxy6UxlHJqhzbWadQM164Is87YjvIdC7KNCbO0AzbpCfkrnc374vY28J3NmstcatLlXqA0XXkdhazEDUjhIWwrEl7Ugrzx179/F05cXELf9r+EeUU0xa4i0gaw7RSvsHnWQO1TxU/2REaYItTOE21LF9WuY1bbLR4iA4/61kbNkj7oLmAq6wm7A4wcM53sxybeoIu6EBRIiBhywaOlJN0iZcwBL9MuKPDRE3iY0Nd+74HJYKuKINXiH9l2y3kTsiMFGABLfsKntf9p1Y5GjOOGPAwGJb0LOyUBaqi+vrZhE35A/qJwafIvcw/Dj1+Ax/VSq4No+3fmh3jtu9FcTiltlVpFE02IVj81VWGWoamgWHEpp9revPTCQuPuWaTi0Tg75bzMSAEweasWKn9IN8yq/xiNkImZ+daQWkYkjxCKQUmVrDOL7mZUbutRC+BihlWyddBUOYBa/kaV2oLGfFT/gcHcihcd4F4GhXswc750JHga7PuPzMqW9
 niYiRvYW
 jLYiR6WpAlxsdVV/96Sj8m1JGAlvMZsrGVi2EMpw8EzDKTtb2bGdsF7VigUSfaN6kveAPo6+Uo/IlRJ09/HGXJ0DA4LPEdYEfbRvFRQGxcyRCxejC/EvR/sBNV+ZNoLRok6SUs4FDGG9b/S5FeV6wlkToQ1DcsKhXwG7Oy9ELPUZn9wjuMcjRe038M4DK8OHZFiznVFR0wlKkCaO4C6H0R3+U676NV/So+y6iiJvm3SKHZL5q5V/cphW8jL2m8g/6epsZvhvv4VbO7FfDLAWGZDee+jtYRuLTvpbbi19itay+clO6nTnHvBhZz7YK4VcdwW1yWSgx4k3NeiKTbVFu/PBgLUKb3Y/g1w2D5muZGsXwXC78Lx9K6zF/burUYdxAUZoyTrRdnUkDQSaOEtE1hYcprMqHxS2ErN0Y7J+1yHmATY/aq2OUg2lsma5bEXYAk5DO4lT+byWVoUQWb9wiDTn3gUKD5i25VBypDtTb4z3ly+is74GC6qjFVIVDQpnrjhsbrqGgtI36hsl5pzSGmQrbHQxGne3tm0N7hwSiJoxGD+Ensw2s4IYaVc30YqVpuyQM3ti1P2CaYC5S0btkd9AyqwMPlfKmggPvK9uNGR+kc6TcT3rXYHi8GUNHA4h9BVXclw842JUWxqWoIDgtgSRvRWQD1A76rGt323L/FI2iFEdC22ZQsJ+K8Am+pBE9LxCF9PLKqzVJEUnSVo77BBTqpA3LqvlThkVsYV7wJCAKLTQ7MTroEUNZAsrg2u7mHg/d6DPkApmfbklWq6Qe+YJaruFJZu4sp3OTpsWNzbXt4biU+hMD6pwQ/AY5Ajx6All3+VnJwCB2wdXVxt/+LSjY/A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alex,

Thanks for taking a look!

On Mon, Dec 21, 2026 at 11:37:37AM +0000, Alexandru Elisei wrote:
> I think we should skip nr =3D folio_nr_pages(newfolio) instead though, an=
d
> mark all the source pfns up to i+nr as not migrated. Can't put my finger =
on
> exactly what will blow up, but it feels wrong to migrate __to__ the tail
> pages of a compound page, but skip the head page.

Good point, but I think we're fine here: for a compound dst only the
head entry is populated, so the tail entries are 0. They hit the
!newpage check at the top of the loop, which clears MIGRATE_PFN_MIGRATE,
and nothing gets migrated to the tail pages.

If a driver did fill in the tails, __migrate_device_finalize() would
blow up anyway, since it would unlock and put the same folio for each
entry.

So I'd lean towards keeping the one-liner, but happy to send a v2 if
you'd still prefer clearing the whole range explicitly :)

Thanks,
Pavee

On Mon, Dec 21, 2026 at 7:37=E2=80=AFPM Alexandru Elisei
<alexandru.elisei@arm.com> wrote:
>
> Hi,
>
> On Thu, Dec 17, 2026 at 10:32:28PM +0800, Pavee Zheng via B4 Relay wrote:
> > From: Pavee Zheng <pavee.zheng@gmail.com>
> >
> > When __migrate_device_pages() sees a destination entry with
> > MIGRATE_PFN_COMPOUND set and a source entry without it, it clears
> > MIGRATE_PFN_MIGRATE to abort migration of that entry, but does not
> > jump to the next label.
> >
> > Execution therefore falls through to folio_migrate_mapping() and
> > folio_migrate_flags() with an order-0 source folio and a compound
> > destination folio. With CONFIG_MEMCG and CONFIG_DEBUG_VM enabled,
> > mem_cgroup_migrate() triggers
> > VM_BUG_ON_FOLIO(folio_nr_pages(old) !=3D folio_nr_pages(new), new).
>
> That looks to be the case to me.
>
> > Otherwise, folio_migrate_mapping() copies the anonymous mapping to the
> > compound destination without accounting MTHP_STAT_NR_ANON and
> > mem_cgroup_migrate() moves the single-page charge onto the compound
> > destination while clearing the source folio's memcg_data. Because
> > MIGRATE_PFN_MIGRATE was cleared, __migrate_device_finalize() then frees
> > the destination folio (uncharging a full compound folio and decrementin=
g
> > MTHP_STAT_NR_ANON) and restores the source folio with its memcg_data
> > cleared.
> >
> > This mismatch can be reached in nouveau_dmem_migrate_to_ram(), which
> > caches order =3D folio_order(sfolio) before calling migrate_vma_setup()=
.
> > If a concurrent partial madvise(MADV_DONTNEED) splits the device-privat=
e
> > PMD after do_huge_pmd_device_private() drops the PMD lock,
> > migrate_vma_setup() splits the source folio and populates an order-0
> > src entry without MIGRATE_PFN_COMPOUND, while
> > nouveau_dmem_migrate_to_ram() still allocates a compound destination
> > folio and sets MIGRATE_PFN_COMPOUND on dst[0].
> >
> > Jump to next after clearing MIGRATE_PFN_MIGRATE so the mismatched entry
> > is skipped (with nr already 1) and __migrate_device_finalize() cleanly
> > unlocks and puts the untouched destination folio while restoring the
> > source folio.
> >
> > Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zon=
e device pages")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
> > ---
> > This analysis and patch draft were prepared with the assistance of an A=
I
> > coding assistant.
> >
> > Compile-tested on arm64 (Debian GCC 12.2.0, defconfig with
> > CONFIG_ZONE_DEVICE=3Dy, CONFIG_DEVICE_PRIVATE=3Dy,
> > CONFIG_TRANSPARENT_HUGEPAGE=3Dy, CONFIG_MEMCG=3Dy, and CONFIG_DEBUG_VM=
=3Dy)
> > via "make W=3D1 mm/migrate_device.o" (0 errors, 0 warnings), and checke=
d
> > with scripts/checkpatch.pl --strict. A full kernel build and
> > runtime/GPU/HMM testing were not performed.
> > ---
> >  mm/migrate_device.c | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> > index b4660eeb975a..8b6396b666ec 100644
> > --- a/mm/migrate_device.c
> > +++ b/mm/migrate_device.c
> > @@ -1223,6 +1223,7 @@ static void __migrate_device_pages(unsigned long =
*src_pfns,
> >                               (dst_pfns[i] & MIGRATE_PFN_COMPOUND) &&
> >                               !(src_pfns[i] & MIGRATE_PFN_COMPOUND)) {
> >                               src_pfns[i] &=3D ~MIGRATE_PFN_MIGRATE;
> > +                             goto next;
>
> This is definitely a logic error, because a source pfn without
> MIGRATE_PFN_MIGRATE communicates to the caller that the pfn wasn't
> migrated, yet the code migrates the mapping and the folio flags to the
> destination.
>
> I think we should skip nr =3D folio_nr_pages(newfolio) instead though, an=
d
> mark all the source pfns up to i+nr as not migrated. Can't put my finger =
on
> exactly what will blow up, but it feels wrong to migrate __to__ the tail
> pages of a compound page, but skip the head page.
>
> Any thoughts here?
>
> Thanks,
> Alex

