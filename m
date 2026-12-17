Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 40CAA606A338
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 09:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mAwz9lcX
Received: by kanga.kvack.org (Postfix)
	id 67B376B05B2; Thu, 17 Dec 2026 04:39:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 62B2B6B05B3; Thu, 17 Dec 2026 04:39:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 519C46B05B4; Thu, 17 Dec 2026 04:39:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2CCF66B05B2
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 04:39:56 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 21165A024A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:39:55 +0000 (UTC)
X-FDA: 85552978350.11.609198C
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	by imf21.hostedemail.com (Postfix) with ESMTP id 19E231C0016
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:39:52 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mAwz9lcX;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of cecwxf@gmail.com designates 74.125.224.41 as permitted sender) smtp.mailfrom=cecwxf@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797500393;
	b=Mwt4CHV4Pe/ZpNlDa1q7GDaw8z86rcjo2joxd7MoAbBHjY9dzO1rYT6TU83i98bz0GlA1n
	wrQdVwgknRsn7ayp4ptfY4RXU9Szw26MvX9wT6BbS3WoNwkceXINOnrmcRX/1XLFnbZCQo
	AUCd2MocuMUm4aQF+GRowYPYoydfQ1Q=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797500393;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UOTvpemzBzAspX3DdYzNE6r2X/UvHltJxcN96/RnTCw=;
	b=366G1ejINAxMzHkmXtezxCaJi7rKuUOXNacHxNSXHYejlHyhu6A5UQxv7CiMdbT4NoVmAl
	XNFWVmCItrZ1PZvVeL2erQVs+qaskksuXzy55U3jC948kkjd+AHZCXH2zrzFaBcCjyOh1w
	ik3pgsqmMWD0xZKiNRWPwS8qRGyLSvI=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=mAwz9lcX;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of cecwxf@gmail.com designates 74.125.224.41 as permitted sender) smtp.mailfrom=cecwxf@gmail.com
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-680a630db55so67731d50.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:39:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797500392; cv=none;
        d=google.com; s=arc-20260327;
        b=RZWlet7CYhkFRZu6mH+zD3jQigzClH6VRKRtZ9R//w2FO8BTz3Xb7V3fA2KiVyVRDA
         HyzKmea3mKfBRh1PrYALZyUMSMcHkeaZSdT6VJVwXXesvt0ZWBbVJWJPTDErjRlJOxht
         mdPgCleUjIiDYkNpAtiBdbh7U9sivpmefHCLKVt/9+lBl+DDcX73GX9mVjkwU7TsND36
         AhatMixr2dOWsEpX0yl4OZkDSb+uaf/if7ZwYImXESmkBn/QTLsWes/nO0O7viua/BA5
         Po5kdiKT1Mi8Gt4iGBAAubCbA9DTtbMxlSGp+7mGxLAVhtMJIGG8rwzHheQmRnZTintC
         idqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=UOTvpemzBzAspX3DdYzNE6r2X/UvHltJxcN96/RnTCw=;
        fh=0KpIEHukV+F1HFlq4BuEr9jTJ5murPJoUpCdachUXEs=;
        b=U/cJAbQuEimu9/iyj01evEts0EZSAZDBQJ7pxMPCimA0FDvPTVEpK9yaLGLfv88qpk
         6yL7OCCSatiZ6bAjHSARpIx0SD0390I5b5vO1qEpyPDQFXfgvyORKaaBM/sOs/rA2RCG
         7t/J7nPcDTIFqzVa/8fNn9RwsnhhsIdrOFtzxUXThNlxmWSY6OUKBZLTaEyhClgpEaHh
         cwJlSds5VgoMdrMIYCWlFhiWRqiUpsw6fxw4mZE21cCSakd9fqUxAi0JBLJFFotBuHG3
         s5dto7vW4xinJmUm2Kq8Pr7bbVbZGCod2tNNJnXV8fvaSwB/hN592oEhrQCM8FTi8O5H
         3z8A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500392; x=1798105192; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UOTvpemzBzAspX3DdYzNE6r2X/UvHltJxcN96/RnTCw=;
        b=mAwz9lcXCnjtvuEnUHIQs8YqAJrjnCOgxjnzofmL8Dr6g/y6g47Gl0//9cHOXX7we2
         ZvMLz9RidjkKxuH41uqS7H6tGnPYw5e8iZySFcIxD991UIdTnSp3XcacxH10IZEu6ImS
         ah9BNH5C5qVzSlH4bWsdrG1Akto8ax+dE8Ht17eC1YOa8Ur2jZASKWGLh8v+PcHpT/Sc
         0zvRsqj2jNf3iwdsGcS2elVtp7f9YCacKSZ2ad5h/5P3M15jsapL0yPiTn+HvDe52erV
         75ynkNToKTXEYcCfxeZd6YBAJ6drvxL1DF6+bbHTJTlPvnglwqGArNIr4MnyN5KP13k8
         6Qog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500392; x=1798105192;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UOTvpemzBzAspX3DdYzNE6r2X/UvHltJxcN96/RnTCw=;
        b=Rfl3ie0bfD+/JI8Wdo33buiRFKR31R+DX1ELN0v13OYVpQzj/UhEoci+Ed+9A7qgFZ
         M6eZbcs8XkLBiuUDGnJcPsffy9ij6LvhzQj26yLXrkOnCjuYTseEKjluGPUkaixj3wlz
         BzTXE/4h8wG0cwZCq+sAvfbWjUcYOLK6+QEZ/D4sJgHKsY2SvZs6Xg6SduawLJRAsPj2
         ExSN4MVesgOdc2SuSryK4W8C77FYAHAb7Ft3bLUpjXxnRGPnRVWxFH9IkPNvgyF54OtY
         eyG2VqbkKp+ee+8QzWq/a0gUfggiZ9LUEm97MNa+kKuVAkeKkRbIFUoDvu1EBmslLdFy
         au+w==
X-Forwarded-Encrypted: i=1; AL+hErGeUYsbDFIWmFJcD/pPsuFTctKCnqcenmHARF+uLIwbaz2LWYJunxUiWKs0l8YZ4aoVK7czkd09+g==@kvack.org
X-Gm-Message-State: AB4q+uEVZ4WM0sbMe8qPnGycZbivNdBe0wQc/wtRUT5x7VcGjQFw2+iN
	i8Ag/lwzleDUaBaFaM8/ptuy9xEm0WauU8yQP4z9GZwedTu43s7akNdwfSUv9dssg+Nji0HoenZ
	vKlX50a7GEy3Sv7qp387C2lRSruUGI2E=
X-Gm-Gg: AZFdTZfFiKv4cNzMDYZVJO3IGgajQGJE+azdmxiV/+dqkF9FFU/dVCVQen85pbIfMnZ
	O3aaqoILPax5vi7vSC833G/J5M5fCd9oqlNg5OpgNOgJoD96WAYlyIyfQQ6KYkpqudcl43XpUCt
	NDpqyzKzh/YLQiJcxKjdJNorquW5K57xyLaPcBqrNIIDkc8qt+IIZml/tmHymlWdiw58RdfY79N
	9feP+0SMe4UkNf9cyp8OpS94K6L5YBFZhwtoMrC+FaAHBqfWFA8MZGY1Xr49BVI8Xes8cMzJxuM
	b4E39P8PZn8XKs6T80K0VBLEAySjX9QuiZWCjiPINToWHXaAD/UZ3Uo+dmBTmG9v8bvO3xnJpMM
	y83WFDmrW0SFRRVWcFnvm6BndOa1uJNi0z5Xux6808pdtF4rHyM3GZd8rf2DkpfwDUJ8/70SUPg
	bkzw==
X-Received: by 2002:a05:690e:190d:b0:67e:47eb:8f80 with SMTP id
 956f58d0204a3-680bd624abemr831855d50.5.1797500391901; Thu, 17 Dec 2026
 01:39:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 17 Dec 2026 01:39:50 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: cecwxf@gmail.com
In-Reply-To: <CANOyQmG80mc7dde8xLatT0K-NQgjAGQE3hExojwHan7O1Lvxew@mail.gmail.com>
References: <CALp19vf6zng32xdyXhDMGQWjuUd=KSNQ1bWXOyYHBX_xZTciHg@mail.gmail.com>
 <CANOyQmG80mc7dde8xLatT0K-NQgjAGQE3hExojwHan7O1Lvxew@mail.gmail.com>
Date: Thu, 17 Dec 2026 01:39:50 -0800
X-Gm-Features: Aa3M54qJsGNEs7PTnl30w3yG65BDvKt6Zh4hR_5335Q36ua2r0poe2ItE4IDFT4
Message-ID: <CALp19veX7GG0mgHnGQfK6La32zxf9qQo_JwL2xkoN6h3a-a-Cw@mail.gmail.com>
Subject: Re: [PATCH v2] selftests/damon/damos_quota_goal: warn about untested scores
To: jm5905938@gmail.com
Cc: sj@kernel.org, shuah@kernel.org, akpm@linux-foundation.org, 
	damon@lists.linux.dev, linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: fkbkkyaphm1p61bpp7ppwzy5m7jdrq9g
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 19E231C0016
X-Rspamd-Server: rspam07
X-HE-Tag: 1797500392-577010
X-HE-Meta: U2FsdGVkX18Ha09EodtBo7MlBoy1uYP1cSXWcVl85DI4DKRvEKUy3Y61TNlqBk/sWiNF3vlgpz2vKxHSpK98SD8TTQwqbGBdKOYXWGXOB3iZZO4/JzQmwNuZ0tmX7lMUgw6NpbWcJsvqNqW8NL6jDZBlLz4zqFlZuDo406m7GgZ2B81Vq3cEeXK9CLceRljwRZxuPN6fFsNuxn4ST1CBEDLPj/meNqn97+xxbZ2VlSaMeqBPiPcjD4UthkW5dMn+QsvTpEl9k2dPeNGB74EOiR/RxolKhgrfN1B5WucnDP4HsBHE3MPj1T6dd9ZM89jhDkVyGN+LaawdOA51gL2pYuyj0wZco1iQluqwLbDhFsvflcmFM6nCVRsP0QNzqPMPUSyxkPBZwtHARHeae0f1j4WEuA7iqad9BCQ/cstNCTkAhdzZmvrJdiWIaS44AKxV+BLGsUyTL06tzOWM5EYVlaXyQZb572IuzmW50qbjtmZhf1K5EmmgdZPWKQP+rXRvsKKIxeKD3Bj9B6rCbMMC/W8FmrCBfLHIqoEYl4/17TwnD6nBZk1yZPhKGm35wgt/2IT15EjcDXv6JYHeUQ2Nkzo8lWtxQxhSNtgmrV+wwKZ5o/iZLGBSgigdZgU5ConLR3q5JaGAcgf1nBf8Gxtex0blmgeah//EDoErcaNE7AvKd5TwfwJfJA6fkigHayNKJdYaYEFbV6C6n5zPA6oOM1Ef7tvbG3Cv6o36q7oFN5iE10lPKIrtX+ABr6v0v1BeuPwMKwv+bugaiSZkeUxT3j3CeagFq2CqYecTDOunhvcCTiKlY0A9SwFmjI6qKQ/h25nAuMlFQrBqq7oIZ69Z7G/RpV2b3/t+jnR/xQiRgri9UvPvZxsWAjqG0KpVJdZic2D+CsLLQIxVPS4xgRCMx9q/InoyVXjkimdqc6pRFxdEoJPYp87JYdljAy4In+OV4ivdge9LRC+ojPggJPE
 DXUUPxm8
 2L6M7/5K98yIDV6h4Z94t9eXLTbSPeP1XO6N7Tub9hxFSoCQtIyRyvizznCvQ5v+NY8yTp2vQM5mb+lwkds41gn68bl+JfE9gf17GlisyV+6vi+x4GdRBSI2Yl7mxl1e3HTAbqyMMmBwWAb2Ndn0+eI+Py1sOyIgklG2GfHtCgRqYjxDDnn/IrA41weqNZUK3Co+RU495KIWxa6YNo9kcN0y/PKBfOKw7k5u2Tvaerk9iGRQ9Im1aAazLWBBkxj27x8art0sRPgqahyOBsP/qbP2LtqURMUFYBdA9smaN5Vrx29MkvzhCZzVv9SLbcuY4CAKPx3nOHJtBZej0EU+77lDmBmha/0F1bi7sv30IQUti5HTTzpJWIBANbfSAhIbzWqSCcf5jyowNzK18WinaFZZ6IGjG2lUgWf9j7V3lsmaxtJxgdGucZLqpOT4gBELkZigiarhNjyw0Ri6zvw5wTvUHe/1gvtLEnEh5Ke7REi5BtNbxlFHnXt6Swghcxh2TVIyNKYp2oBm+i58OTnmYgMUPJVSvptrSb2y1BLR/FsuP+pldlgSijWDYf0hwflGhWjLXxP7lD+ITyGOG7j6djfL8aVC04mk2mn4ngnEVTLSStPBG1UcE/gA1q5O9J0LKlxrPX/2Vd+RYav7RX3mFzjI/9sGeeOuzRPUJXLUxoqdEHpS4NAwgM0h1jaPdRr0J1W62US3UgLJA7W4yKDMmwQk9BMCukPfmbI225RvWfJPy2EQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aveline,

Thanks for the reminder. I'll make sure to leave more time
for review before posting future revisions.

Thanks,
saiph.wang

On Thu, 17 Dec 2026 16:58:12 +1100, Aveline Noir <jm5905938@gmail.com> wrot=
e:
> Hi saiph,
>
> On Thu, Dec 17, 2026 at 4:51=E2=80=AFPM <cecwxf@gmail.com> wrote:
>
> > Changes since v1:
> > - Warn about remaining scores instead of failing the test, as
> >   suggested by SJ Park. Drop the workload exit status check and
> >   the Fixes tag.
> > - v1: https://lore.kernel.org/r/CALp19vetRnyis9hqRE-Mw0FXjYPn-0zDZXoc0x=
iuJ6z-V0uUXA@mail.gmail.com/
>
> As has previously suggested, maybe we can leave more time for others
> (say, one day) to review
> and comment before posting a new version, unless there is a particular
> reason to expedite it :)
>
> Thanks,
> Aveline

