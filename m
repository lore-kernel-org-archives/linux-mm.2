Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DBF29606A69C
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 14:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5e/KqGO
Received: by kanga.kvack.org (Postfix)
	id E9AEC6B05B5; Thu, 17 Dec 2026 09:40:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E24AB6B05B6; Thu, 17 Dec 2026 09:40:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CEB246B05B7; Thu, 17 Dec 2026 09:40:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 630D06B05B5
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:40:32 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id E7EDF1202CA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:40:31 +0000 (UTC)
X-FDA: 85553735862.12.6D911F9
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	by imf21.hostedemail.com (Postfix) with ESMTP id E92EC1C0013
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:40:29 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="E5e/KqGO";
	spf=pass (imf21.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.128.178 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797518430;
	b=FuDufdFUF/x3X9fmuuQ7EPfZCZTTVZ2AMSwWo0oC3jS5sIhz2gxVsxgP2QnUBqE75Bmo0D
	ywGoUHVgMFGiuSvJG5vX+DWfQFJwBwvz4MdEaNItYRvbDEQ6AtDXTkXgjsu4t+MjsO+V4v
	opSl7R2UiU0KkJONFrGOkN3fpPnIXy8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797518430;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ydL5w8uJxKR1WJ8Wk5FakTzAm11wgH6veN/fOVBEl04=;
	b=OM8BvBTVL5rumrfcQ0C8vaCaeJjE+G52VDyfg1okDoNYLFDUEsTx5Ma9lOk3GJIpVw9lIe
	bl7ZFL2EDKiP1y9lK2KDRZ9F8XW7gnufUky3dEVMRbo61A0yc/cJ4ZfbLiQUHqYG1M10K1
	Mc8my2JjhCVHM/utmOsjrvDvcxs7Ec8=
ARC-Authentication-Results: i=2;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="E5e/KqGO";
	spf=pass (imf21.hostedemail.com: domain of ekffu200098@gmail.com designates 209.85.128.178 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b6fc6923f7so6537197b3.3
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 06:40:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797518429; cv=none;
        d=google.com; s=arc-20260327;
        b=aBhfh41bh2+7p0RLkGywFpgbOLhxC5IlAePGIaTuUMb/rANJU/SS/Gthyo4C7g6SKn
         7yPWX1q30N3F06oOjnxpHN43X6p7aQQ4K/W12+wNHY3NoO7/zZVL75pJ5eJdCeiLa1nL
         aEtnrfixxBjvsFcu/06B/1VoTwvTS55n+VztAaH9ljA/zo9ZnDuD/ARPxPmdjQArHaib
         bV30ZLzSEw9ztE0VYNQseTbbmZP7yuL8RAypZ7j3y4HmyEufCkFDeZDEN+OYLmQctDAR
         koNKKflDmxD9XnerJTnU9I8BFyJ7WbvaDInmFGO2Fcah/EN8oLKu82zrBY/51ZIaU3qu
         UYAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ydL5w8uJxKR1WJ8Wk5FakTzAm11wgH6veN/fOVBEl04=;
        fh=fgrtPgXAq+4TOU9sI+6lAE6pWh9HKR14eLlBikJsQqc=;
        b=k/X4yiY/kdvW6BWlL4AU1znJoZSKB32iCvezPcJID5zfR5BzZ+vw/sq6emu8gUxwUl
         DoMkCuBRZa8iVjLw2T1HaFkTOpAflEvcOnkNZMPX57kXW85I9fzwUjxLFJwDOr3YmH9I
         FsE8CrMvxoZT9JUDkjY1cNpS17vgeukvwsowB5mJiyAgoN42bJ3l5gzyvBsmHmWSSTVi
         gOUOPAHfWkxAgzl36CMmlXm5furpmyDt5V122MyGf/RwpVORk1JagUChIyQHNrHHV4bF
         HgOob248hFcuLNBhKzTNW7jwd7vYM+/m+aMiVmPQX+DrGQtSMx3onIwdHor97USunWAy
         VVeQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797518429; x=1798123229; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ydL5w8uJxKR1WJ8Wk5FakTzAm11wgH6veN/fOVBEl04=;
        b=E5e/KqGO6KSJAzIEEyJTqxS/w8+HCiS7U5wKvkvi4f2+bcRLCF1KUlVub2TWlAwuaH
         +f5qKtOCej0keXz8IAuwFT9iARboxzDzexOr10K5JJp1bOZjdpEmAY3Ynf0Tc9apLKLB
         UI45KqXSt+hyWC0wA/QyhfEOBT1Ly9W+SkP0H94ralz/PfLh3kod2/HexEwd714FKpSt
         OLVXmr25ZP6wz30F/YQkW1Z5elkf+Cbv/MvBsbNU1ij9gSf513R/GQvUhLttNQqNaX9x
         R5WSSSqBGsMoa1ZTzjcPnzZQ9fGmUIN9SVQbNg9VjjlgDIzqDj9DsVmZSwZrwJ64r9n9
         n/4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518429; x=1798123229;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ydL5w8uJxKR1WJ8Wk5FakTzAm11wgH6veN/fOVBEl04=;
        b=T8Peg80fvzGQtUA8SP/U1Onv5FIf+5vK5/UYcP2j5yXbGSpgJ9X0md/0CxXJGblJAY
         BGSa5n0T3QR36s/s4Hdwhm7ngqSgp3lMvV0Xn1RPP7IIK6Dw8YPa3J0q6BvyhulWnZVq
         tgoFOIM7ES3fxt3HAYfngDRwxdrgDXygMUJtncy9nN7Ws6n9rv3bE9wVrLT6tA2we4R5
         JTakZv17Pq8/c2p4XjcvPm5cgcvALcMs+0r83C9+C6K7CXzW+LZg4ScSS5TTQRgAWsv8
         I5IjA37GU94ZmIGv99FufsofIDkaHVDob3bYmaNo2v3AqrSz6KCOXp5ZQPlmPxjD2fEg
         cgvQ==
X-Forwarded-Encrypted: i=1; AL+hErFTzJiXClnd/VACHpJ5KPn/LXK8O+w8Q9H7LtSTi4lkqoSD2fgTfdlG5/eYztQiD/omB5PmL+PKQg==@kvack.org
X-Gm-Message-State: AB4q+uFoV2EkBnf83HUWfXEnm69cr1t+N6Mv/uqr47MzIF/MwZKCVf0z
	3iKappy7PW1jqdGGglm+kf/e1vz6zW9Wmdjk+i+98jka4XdNs7ucWviZSZCC4Mdh3FLN+GcwhGX
	/5X/xvUQeIl1gZWfARCnlRd+7mCSYka8=
X-Gm-Gg: AZFdTZe7KVpRLQh58M5ukgi5m5wndH1LVh7pbXg+J1epKZasV+No5hOV94e9zc5Oqxc
	RRXnuG6RIQ7uqUotQdQi7NQ9RwMBjDsA67qFQ7R4YuQpBethJgZ2mnTFuSCiFjtFEwoty9GoOEB
	1pcfnekkz6pafvVmX6iCiLdVV4DCsHfFKTzqDcQ4Cn1YZk1N4Uul9sOm8OCnmVe8D0Ujke+BNHq
	1871XvCV2kgr40PZikDBwDEM+slK/TABEY3lnXtWxhzsPLNei8lej0uThgrU9j7cE3dMe2aIWnt
	r+m/jNwpSDjA0mCFmYgYeozg2ZtTJXeWfD6o8SshElI0h4p9siaFpgxQMjvLCw5uS3FSyWJ/2hx
	VWMPMRxACERl1Sqejt4620X6UdfBvXiJQUu3Xz6EYAqMEezDJ+b5eScPpp3vh7OSA+fAKrnsww6
	aPG/DUCeWKesfPyDzM60g+H6lcotPr1Vtyo0Bu2iFVoAejNJ0=
X-Received: by 2002:a05:690e:419b:b0:680:b691:4650 with SMTP id
 956f58d0204a3-680bd4b1ac4mr786223d50.44.1797518429018; Thu, 17 Dec 2026
 06:40:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214174009.95841-1-ekffu200098@gmail.com> <5e1231d2-6a28-4d34-a607-b09a51c476b4@kernel.org>
In-Reply-To: <5e1231d2-6a28-4d34-a607-b09a51c476b4@kernel.org>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Thu, 17 Dec 2026 23:40:16 +0900
X-Gm-Features: Aa3M54oZn6ezfWAjLkma7_2k9netdSzeRB9AIxPoF8lsAAmd8p_Au8lvoRVcUNU
Message-ID: <CABFDxMFJs1_JT1EYD84ZmhV1pi8qUs9hGbGH+GdM+bXK2GtWMQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] mm/cma, crash: fix wrong reserved CMA size in log messages
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Frank van der Linden <fvdl@google.com>, Jiri Bohac <jbohac@suse.cz>, 
	kexec@lists.infradead.org, "Liam R. Howlett" <liam@infradead.org>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Michal Hocko <mhocko@suse.com>, Vlastimil Babka <vbabka@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: E92EC1C0013
X-Stat-Signature: r4gp3dcmfkj8m9w4zysybwtdsm7todt8
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797518429-755990
X-HE-Meta: U2FsdGVkX1+a0LavR/VmXjSN8HVpG1gkWkl/L0ZCUljKh/gOv22tvIfBGSzukBj5TVsCCUX2va2PSzCL1shxvv3RXBGfzk/+7jbY390dLskMmXtUlzkWSEMb5GFhAx7O+ws6GI+6tlj7fAWZMuKdZGaVyvKuprNv1zAKfSuQd72pbZGDTONpp1wV/HOb/zNg676gPLhEOO/N7L9ZaHZXKyA4XEbgv3aNgwLrtaq1C056tnu0ezcLzIRROYmZ/gFvWcsglrJAaYNXBcW1FZDdN1u2ubyXHdzfHPPeUIyH5uT15zsAmpYSa3HN1B+u9xzwNu8Ghl5C/sVZS7p1fwDgFQncNOw+ifjEeflx+F/BqmRwFddf1I8rE9St/UJRMdMu3iZDbtiAPV9aicQukmLjkk/Z4qqQR3n959PKnUsj5s+WFidU5OS5jte+/P/TZFCZoQcjDQv8kzHqHIWAFEd2FGh+vvdQvY/TwpuNDbg0DCewGjpYZK4aYd9OEHw+bQrEBtKfRUxqx2O4ymtYLyAcWElNzbjv3UCCiPLFtnjnCekM0mLowVdErfB3KS06StO7d5ux2tVEYUb1ihPVhIy/J292kODfP9O7aIP/64ww3OpSpaHQvUHs+Eyt9NW7CKU6F7wFrlAjJwUZqn1HI7yMPOqkX/ZOjMQOrGp/VJZ4ChlieP/Gy4v1W2poy403l/47yc+v/NKm/e2BqQoHOZ+onPNNRROqSUOfwD+C3XGBEFWrYhoGiW1RZa9yiJPJRmeT+57maUd9bZztxWKFheZpFuliQ7LitFML9bZAqjTUD27mhr7PKoObOAB7Xc32eJxSBCm0lBvVjXRIj52HkIcOaGEGPYM67Qxa/1nJvLQbgG0pdS8O4UPk2H1NkpbVndrK7L59lMXhYpuDAb/ECc9qkaV4ofm15WjgRj2Ym/+c3iVTxKrqzZPRh+NnCyyZDQ1bTyduqGc+/uhTs+kDmIf
 uAdS+w4c
 +7e/bfBuUCYdV60yr52+8P+qDsBQHDTz7AdFEqVapW+pwrPXoR/RB6vgspTKc07meiABy0Ii9exlnAKyxWDdfhpf/DorPtCD9AS/S9T+S6e/VOpe1rIOZmp/Tftg4FPeHKoS5wb/hhp9RkBU5VaXjAwQFEA0wbTMSg2Q8hgz40aU8K8kETH0a2a4Y14bk1NKcmqP/VtE+RU5KH/H9LHPXp6KYBGOPcteXUQnxqNfUTPdHtahiTFfaf/XpfDLRu3EP6GqxkI3OxthDZx1E0jIILB9W37c6E2B2QKsfC9Tm24CnqJ2QF6ALIDVsyq6YU/W/axMK/vy1cgx94JMXG7+Kpmag4Bm0FGm+fTm3nZDVyv32WUDbbV80DJMe9Nf6NGSE228AcXb7Q0UH1TDa1muXtkwALmKn8OiYqItFyg3PyyRZRFe2yRwwYjiEXh6lMxnRt5TLRqFV2lo+WsOLBk3w/borKFzICvbiZBjO3pSFU8zC6hT2bs/EmYUlhp3NfCR7hkY/BO9PNfZ5mIY8pJlTZHZpz7vCvjZ6yX6m9mGCUVSpPjLoYkXIl2uGqVZfzr496QnNgJF8n5RAxgURNfVI5FTDYKWTo880fB0xBa/bEx5S90gbQQmwqggM2xVTMZ6M98rTaP4JX8pVEFIq9RdGlRRmTFeZwIvaFvJlxqLXQZ4yXos=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, David

2026=EB=85=84 12=EC=9B=94 17=EC=9D=BC (=EB=AA=A9) =EC=98=A4=ED=9B=84 11:15,=
 David Hildenbrand (Arm) <david@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=
=84=B1:
>
> On 12/14/26 18:39, Sang-Heon Jeon wrote:
> > Hello,
> >
> > cma_declare_contiguous_nid() and reserve_crashkernel_cma() print the
> > requested size, but the reserved area is rounded up to
> > CMA_MIN_ALIGNMENT_BYTES. This series makes them print the size of the
> > reserved area instead.
> >
> > Patch 1 fixes the message in cma_declare_contiguous_nid().
>
> IIUC, only patch #1 remains to be picked up, right?
>
> I'd do that after the merge window.

You're right. Thanks for the review :)

> --
> Cheers,
>
> David

Best regards,
Sang-Heon Jeon

