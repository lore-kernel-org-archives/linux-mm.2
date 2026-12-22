Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E2AD606A334
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 21:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/+uLDbP
Received: by kanga.kvack.org (Postfix)
	id 5F1736B00EF; Tue, 22 Dec 2026 16:32:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5A2626B05B0; Tue, 22 Dec 2026 16:32:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 490A56B05B4; Tue, 22 Dec 2026 16:32:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 2BDD06B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:32:44 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A3B921C5342
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:32:39 +0000 (UTC)
X-FDA: 85572918438.08.57A92A5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id CB0B440012
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:32:37 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="S/+uLDbP";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797975157;
	b=MaFdWkG7H9q1dP3mr+Dk4FRlwoa2m6wTqzIQLGRtnRpKMDfy1lzhAhs9sD80d0FeT2Jp+9
	m5q0sfg8RQS0jXcxAP1f1uOVaiU14mnhScVhIJd7S8oOKCR2MW0UHAzKcyHVKTxMMmivwA
	2j/gWY2b7ZzNBuvDh0gdMPDVB9N57qo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797975157;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=X3rgKCj4iizyxqKr22jmCKlYGAoMAXFh8/Wpea5TE/c=;
	b=IZoN96yIzr4kniPuVBSjUW6HR8T9By2LFGUgeI3ShKyRl/hYtZURwV8TBEEYiZ3phFgDnO
	wHD1PsvOwxKFxT+f4mJAtKQ/V4nt+ktfiO5f6w/GES9DEQBOwHd2fIXTSubwWrR9kWfBDf
	sMEiyyWjTbTlxxr1YVF2/PrOUIz4LDk=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="S/+uLDbP";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of baohua@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4E2C445377
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:32:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E7BC1F008B3
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 21:32:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975156;
	bh=X3rgKCj4iizyxqKr22jmCKlYGAoMAXFh8/Wpea5TE/c=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=S/+uLDbP1Pzm9/zTZ+CFg53BUDMnmkhQZfJk+FJE5mtFOFRsPJXqld8GHXgdOahuD
	 1ESOKc0PWAq6n2IEGvwxOJwNLv3m6xa8bhbCpJVqIK9bArwHGbLp3NS0lxJyxAxKi/
	 vt/BvAxkbWzyPJDw/2lm7YnY4TS4uvcQ98upD0mQwKl005wMvLzkrXOfRt/KBTbCnC
	 U/0F/cVV7BMIzAO5dy13BTwd1fbhJOTfR3aNOGCa0GdvlRXhMLi90XHlCUH/X+2Bgh
	 C7R87oxFf8M7aGnMe7CUQzGCeB4zFbA3WrUcqBeFZ/1kqeWusIVR98Jf1IYEcutZ44
	 Vq5q+/MmrNmIA==
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-953d77ea9dcso131805685a.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 13:32:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFO3Tq2nISYy749YXJ7wjthMaBjemyzGEIgcBDR1WV09SoeaBpA9kAo6O843a9TFysfN98/vRyOAQ==@kvack.org
X-Gm-Message-State: AB4q+uEmp9jizm8VaNnDhJb5sUKkXXeyUzonXb36wkTvFXp4SROhSy6u
	CocTaaByK/TtuBs7wQfe1/qLu/ANzrfIBtCkVAnEE80oj+YS603/pkueLdV+lGxmHOQy+LyxmEF
	NlMgYimGvMJNkBhD4DGEtxkNImxdn9s0=
X-Received: by 2002:a05:620a:4506:b0:952:a916:a06f with SMTP id
 af79cd13be357-9562c00417amr655861185a.22.1797975155514; Tue, 22 Dec 2026
 13:32:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222121146.209419-1-wujianyue000@gmail.com> <ayqRE0ku6lXhipsu@infradead.org>
In-Reply-To: <ayqRE0ku6lXhipsu@infradead.org>
From: Barry Song <baohua@kernel.org>
Date: Wed, 23 Dec 2026 05:32:24 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wgFLHqWfdwSBr1J5BFqLoyOQNxEYgYxrwfuJG=D3=ZKQ@mail.gmail.com>
X-Gm-Features: Aa3M54rP6CB1YdpfrZU4bSYLcW3IxLcCUc47fiKFacH689Lug3GA8goFf6WFkeM
Message-ID: <CAGsJ_4wgFLHqWfdwSBr1J5BFqLoyOQNxEYgYxrwfuJG=D3=ZKQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] block, mm/swap: skip non-persistent block devices
 for hibernation
To: Christoph Hellwig <hch@infradead.org>
Cc: Jianyue Wu <wujianyue000@gmail.com>, Jens Axboe <axboe@kernel.dk>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Youngjun Park <youngjun.park@lge.com>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Pavel Machek <pavel@kernel.org>, linux-block@vger.kernel.org, 
	linux-mm@kvack.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: i6ddnwunm3kq96ipfz5f717qe95nyfot
X-Rspamd-Queue-Id: CB0B440012
X-HE-Tag: 1797975157-224694
X-HE-Meta: U2FsdGVkX1+lo0Pwu5LXEjBpGbPPgn10rQduZWxEv684jlpOfoNf2J3sxHJv1xKIu9xsRbcMd4WBaIc5pRW4/TPSc0/OBmsR3XFZ//LylXFvsSp+tsSJ8RbfgZWL/tqlyvK1EFIqWovM45tLILjqTJSB044eUGDUzWAkG6Id+jElfCLgKlxyf2xk8MlBQJqrhmJg+cI4lC4PfT0s0eqja27j9t/d8EZZolIwVtRsFBqlgESvLMurQo+kUnLfkuKZZYbWIN9W4CcEd3KkAB4I18Qtz2pA8jOIAkbVJRCnSqg8d7XJET7xo/xu+tJMWJoG9O2wyMc0uzP6ZfUGQ2TFgHUMdwru9UZssnssVNrDRM+hT78qDQRB8PJdd5SEJjtLLsQ+NxPVay1Jy/zmSVSV+j3NIs0m8JQWSb07WkTdRbbnNfmiWldv1A6ig1y7qvVGcgISDl4hvyGALRmlDEsYTPlrS0AxzXe12wtZyE95m/UqVwFe3hZ15ptfPGnt2P0QpGaMhXbyY4Z5FKG90owMbMqHPnn7FneRX5sGWJtZh4P8SWTrSlqmne0nmn14zNotFH0S8XYwQXTa2llSv8KfB7/tVGHEZU7sBQdLV9g26aWAJmA0J7qCarwqv3f2c6YCEeOWeKEMkQl17t8lJeguETRLsGVElwWrJ3OvwsVN/zX6KckkZ4GicbU35mbk0W26jDk+1wgTXwG0RQb96I5RIAtyOWPutzeZHV/YUXrs9Rh3t5pxBoarLbR5RhOtVUF784i7j6V6Igho5ZUduBVoRadT44MLFv+7WKMkgKcOIu1pJEyEjBfaRHxVYZZlAXNI+Tl51SsF7ZlLns2Pdi2qoV2a8duQG4mb7CWoQrQcCagIzzzK3xRefLyFjU0bh9XXmE03lrQ5GUhLAaDRr9t7bNRlaOfjlBcmT8Jgv/LH+C8TALXgLr+5ZT0q1eF9NXJlJkbjzfWSb/znD9CLlKx
 dUdsPvmn
 hBpEQ6/SddVkeuOWrBf4YlAtLVnsTlQyoy+GB2xtZDlkVAaXV8551/kTqG+xxapy8zJTXCbS1pwbNOi9oI7F+mv3gO+LKjIeBm/Hy05cM7EtROch+4paSj23TkrK69pfLp17kGSUQFcissWXXX3Dbb3QP0ij9aBgeWKJN4x9yEbtDbGbA7eqPMTwb90H2EB2gsIbxnOpdiKijbmkA87cwWbZEX5L1cdHChHI65jtiLxEOzr0XJHt4L8+glwVMP/C5U+2hNyd5wGcyNuXX/a+godwBXp6tnOx++0WCzf8+L08KFjoAlp5a86boFUPDbT2Zimr1tWLPgdyIZ9+hmpWefOgcXckWoWYcbRego/RGSGJiQE7FW9KECSJ+UVbe0xP8p8lIpoRkhJFSRYrKqVZkytxmG/O+HHCqsJaYdaHPDshcEDpxqBCoGhmSSOZGmDrrrv9yoaoOtG6rtkkXEO2VlthriCBzwlQ06ztmGDy23pIw2uJd59VSTi+O//BrQaVWhKV8PDMCi1NVvVgU9ZKBGboHbLN/kHHKmZ/IDWrq+9SF2042MvGy1uXVDhJhp+IwGGT+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 11:02=E2=80=AFPM Christoph Hellwig <hch@infradead.o=
rg> wrote:
>
> I don't think this has any business in the block layer.  Fix the
> hibernation support to allow specifying a specific device instead of
> picking a random one, and warn when none is specified.  After a very

We already have interfaces for explicitly specifying the hibernation
device via resume=3D and resume_offset=3D, as well as /sys/power/resume
and /sys/power/resume_offset.

So I assume what you are suggesting is to deprecate the fallback to
find_first_swap() in swsusp_swap_check(), warn when it is used, and
eventually remove it altogether?

        if (swsusp_resume_device)
                res =3D find_hibernation_swap_type(swsusp_resume_device,
                                                 swsusp_resume_block);
        else
                res =3D find_first_swap(&swsusp_resume_device);

> long grace period we might than be able to phase out the current buggy
> auto selection.
>

Would we still need to prevent non-persistent devices from being
selected during the grace period, though?

Thanks,
Barry

