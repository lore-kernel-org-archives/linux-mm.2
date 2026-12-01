Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 09413606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 18:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FjErWErG
Received: by kanga.kvack.org (Postfix)
	id AB22A6B0695; Tue,  1 Dec 2026 13:34:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A145B6B0696; Tue,  1 Dec 2026 13:34:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DCAB6B0697; Tue,  1 Dec 2026 13:34:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 61DEA6B0695
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 13:34:26 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D2FF8C0E7D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:34:25 +0000 (UTC)
X-FDA: 85496264490.28.6F39ED8
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	by imf26.hostedemail.com (Postfix) with ESMTP id C71B6140007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:34:23 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=FjErWErG;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf26.hostedemail.com: domain of souravpanda@google.com designates 209.85.160.180 as permitted sender) smtp.mailfrom=souravpanda@google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796150063;
	b=nTn/lS8i7oG88f+fu8/WTDp5pDh4mYu1HTeIq/Mo+BkLQ9r5fE2rgOlSvcKh4jKOXRdZVI
	kFBpelEDC89meQV2z7jKg9pkHNjYUnf0UOzM1KAPGVb3PuFWz/879hkyVSayQXV/bh/0ux
	R6lIt9EjqhtWhfnn3OBybpILZvJnayU=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796150063;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
	b=wd2exryRSnbYhGu7bG0g8sZpIIns8zZvhzZO4/J0tiw6dWkAqJpwwzgbtmk5ZLbcJvFVhY
	Y5yAIbBGNuRxNipDSdoClUKBHZnnV1H/xp7kdiiyOprcGy+84CJWoSEtoPnQP/irXeBvEp
	l5+8MYCwsIkJ+FHEuwYuf4CChIrtY28=
ARC-Authentication-Results: i=2;
	imf26.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=FjErWErG;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf26.hostedemail.com: domain of souravpanda@google.com designates 209.85.160.180 as permitted sender) smtp.mailfrom=souravpanda@google.com
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-54492d8a988so7921cf.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 10:34:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150063; cv=none;
        d=google.com; s=arc-20260327;
        b=WfKpU8oJ7N7cfcAeBkbDEp9hbR6yqyXianhvPXQwXXnCqzvcJ4nHHBSbsy8MsMvbp6
         azeKJIGyN2GL9o3ddD9aPoRC0dpkm1aM1SqRC0tJ9AsXUg8h1OKaY/c4fTceNSYRXLAx
         YRJnYpR5z/cqha83U+m19cX9bP578ymOIvShIHsEQBLVPxZR7emH2tiROjJsXpyZhur0
         rAiRHuXdhGsvD3rU4P/4w7k8MjyUKYtpTjClGAg+zYRwC2Niy9zbDdCHYzKzj8va2Mmv
         fXQ6iA321Rd9WHj9BnoEAUF15LN0kYcifA54Mi9fLUAR3v9MY2fsh7PrdRW+XBhMa3zB
         mgUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
        fh=qFRyDU40c4jdig6VAPMuHp2RMSkIxC7nrVHHOuljhUY=;
        b=cES2SO3ASXtzRLI8xZDlRAl+/LTl87U8fPFb6sE8oB7ng0iyThHZmBaZeIDPS+Mc9b
         A38oCMNOFi8ifAIvsJlzs6Buf8zIeWiP9gdXNPp+IO2z6Nv7+A1GLqfaRYVl5m1XzS1/
         5Y4MoPm/fr4s8dSIOyR4XY/ns8KgU2KdqQu1JQ+qn3nGH9hd+PLNcN07kMjaBaIVBo7N
         GI5h9LMUp4UG2yy7kuWmkGYWq/LsFa69wDQ718jGbHQjbQjCXwsVDmIN+p8AOs6VStik
         FjH0fvsluYr1izfpN+9/wNAQ5+mXXZCwepOeTC09IHsYHyohDCRunoS+5n22JL2Waihm
         fpvA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796150063; x=1796754863; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
        b=FjErWErGluy193FhuIGYDliSqbaekorlIq8ZIFR+qi9DKVY744Ulmzmz3ty27bid5q
         +c+my14vcBzW0hYmppg/OYUs2PzZ4dcaAolQEi6ZM2RAXTznMzq+OAWk2ISJ0tn0OGlP
         BX9JDf03HHqHIq9uU780mqFhyjTPwIbKE42KXpk08wzupzc5cUgYKVCpr0WlHSF+iWu1
         HVDKLV+GzFLhDatRNEKgiWhWPAg4qc0e0iMj7snhRqMW9eHkUnuTCl9n1rGHfyAWDjcU
         8AR8h84HLEfU2bN/wgaagTZfS2hJ/PMstzkRqZZPDZlmKoqaOBsZQxtiYIgnk2jO8d+N
         eBZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150063; x=1796754863;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
        b=hJyFW2ttSYZTdlT8OSZR2sIhayz+9NhTkbaBBpHzh2NICnRRE2pD0+Tz7sOz6/YRDQ
         fPcf/ZXM1WUBAdohq/qszZFNXTI3Mz0KzQoyt0AttTDbz7BNWYcETAYxlMkP0Xk7pc2Z
         1wXb1nSR2o5dPZEtGUNDpF+3dLwn3ucVF5wROWkM6eMW0JhIVDLb/WcC+6zI4rdb55qv
         tXHzZHkD7TrEC0Fh1ikdAOusKGGGXnHAaURHHCa3butGpUDwt4bbWD+Y+M0ybZjxFKtM
         Glct+jQn2nRSaQvRgSjkVli5pniL3oKfZ3u3R0WxFDhL1ZuVvnN6xcNYUCRQ7Fk7e1To
         OZCA==
X-Forwarded-Encrypted: i=1; AL+hErHDk/29SOUEuDRNq+fj2LkTs8hfRR9BA8zdxkPvUpr8vpFhCcckDYhwcGD8c72+V1l2MJUBv/KEmg==@kvack.org
X-Gm-Message-State: APuU4Z/MoOcq5FIAGNxn+MotYxOwQy3peuLbp3lb04s/wmrGwdr07Et2
	8F3phLrC28+DUtEfaLHPoN1vNtOWfZZx6lA0Qd9yrIanrUJTTBJc47b4LpcCIAZIsPBUXVMuiJF
	zIN4FLwh/vyJcrHGkr5C+55aklqQqhw04lH5Sx+Qs
X-Gm-Gg: AZFdTZcQgTD/B5vs4nULthWbGE6IKNwYETGUwEPlO3jYD4J6EmHeDSd2i3OA2iA2IvT
	fPdacCbpSJC+CjUuDgVrk9soUVzgXnOEeAEvAuaHn0aQMWLesZXB405IFnJOHFuyohRvzuShlkY
	jENkTvdDES2ksMVN0jjvwYw6iCcMuEr3KReTtVkRh4qtIk79RAN9kyntJevB+t3jh5VhF75pd1F
	oka/zPyEe0d7NfwFQUPNhSBdUCdsL994aEqvW6LizqwI8yx7bQpYD2ZFIoFbkVa/jF9anyNgigQ
	3w36IK3gRe9NJSlOyRGROnHl3WQiFL3bYuqCoWdaIZYJ//20YInyP36Hlry2mPd05AYUR2ot5m4
	H6adyscJItYVL+LRQ/5hg/Uk2ujbkfXJrTlYPs8p0cvNT4c/33zHDfq3HEoAWTs77qw8HlpW/s5
	kPMmvzYqTHzO9VAhcl2UM0hc1qvA==
X-Received: by 2002:a05:622a:2303:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-55d88ff9f2emr104377501cf.7.1796150062069; Tue, 01 Dec 2026
 10:34:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-6-souravpanda@google.com> <sashiko-outbox-242330@kernel.org>
In-Reply-To: <sashiko-outbox-242330@kernel.org>
From: Sourav Panda <souravpanda@google.com>
Date: Tue, 1 Dec 2026 10:34:10 -0800
X-Gm-Features: Aa3M54qO2AtIw6rEKcvMoNp24_6HcLpRR_li3LNeB9vV3iDi8fiq7D62MFs8naY
Message-ID: <CANruzcQyDhNbeKoWigY9yTJWFzDJhSHmwbb_hffQu-Azhw3Dhg@mail.gmail.com>
Subject: Re: [RFC PATCH 5/5] selftests/dax: add devdax_discard tests
To: sashiko-reviews@lists.linux.dev
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, iweiny@kernel.org, jack@suse.cz, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 8qr87g6a8yupiqp6rcpadcxpzfnhn1xz
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C71B6140007
X-HE-Tag: 1796150063-406294
X-HE-Meta: U2FsdGVkX1+cF31t1OxfFuJuUk3pt7DzBSE44fx8RyRPlWs2zPjyCMIu7sT0bOEVWtIv3ly9kMCwDVpGti35ner45td6ZoBWBH6/oNrMUaT5iSyp9PQjpwalAJtQ2Wp7Z3Qpa0u7oQyRqdVwiHwm9mY7IKhgnt7wUmI9uueThla6nGGOA3L00qCgXjUNXYI7313AyL2kktk1luy2Mu5tYfAH3PhEf1CcNlFBB1cl1xbHTL8oOs6snGcrVmB3a7HJtCJh2Ew49ZYIe6+Ax/yQStvzO47SApPcE1YjTI7Zhj1Dyp89voZ5KaQMAfMgFgIyAgKZ72JlLenfjfFJdFIF6vXQvvj3bcKMWJEOldNQ0j+pPwZ0h9Mw21js3S8ZgTLME49nr6lHaCmGI+prmsxSGzuRlFl20iwF/iV57E1VMvezWM3RZpoRxPxxXYa8n4Bq0uKsOKscAJI86iYBKgc9ulFH6MTM4+H1o0VH4pBCdZeQ+5TwTmHPjP1Hq/+r4RbosZmmKnuZoyKQ/JImhFU09D+kc3dxPiwxUGK1tCaBhRA6sgX5Cv12/3J99lNTetSu3G7IGXSWZTECCn+BXfEGd0HcEjfwhJ/OTXII7itP79SMgLVo5TuIkob4p15PZM3iDlo0PHAQ0LHufXSpngp18TieYYyp2FFYWe3WvL+7KOL7AP6q2/eFxWwhRW0hnAUI+iw8vb9OjB/J+YDB7K6xJHUx+OKI5UehuUTnG3igmcrP7yps2Z/MdgIcbWdEeezZLHpcNtU9M3oL7emtCdwBlLuPaOpCjAcmjaUFAZLyR7JJn2r6D8+3+sWzFbgMIrqzCxdma6SWYY+jup5NcM5dsdxFSwiWnEP3ey7l5CiMbsOq4aBZjWy4Q4FLKAmAKsVJlyUGSC7t0VrCnnLEk2BPCebgBtLa0o6Y6By1XS/QJ3SUIiidW23VSsOjjmopjwZd9beRIvamQ2sWPO2Xezn
 lOtQfKKm
 G4oyWiu/WTIJjtpu65b0vUlpGrjWGykMUps/IX29hu4UjGQEG+o7DXQHtl5C+k60z8d6zeKyt05LGpzfMZZsSBpAdwkHEtApwrbarvdxbbA67mRl5AdSd+Sc+f7W0mgDZT+JnoS4Vumelnqk5aJpo2bF1AlfgtHsxL0Zr3e9TN3apV69cJ6JG0dwMEqLkerQ2WgHaZ36c7q6CSJCGgcgiBLb7sq+FLvH3Kq3SbjuNiZFIpYygn5SdI5jlAo0at62322fvU7NRbk9GSUREWbcAFK5rZowyFF4bY3Czbml49Wtr/0pASRy09w0Vn8PM+gQOsMcSwEiDubyhTmBbKVcpuTLINlK3WTOZUpqzgq5eNohSCuF1zASn3hRixtrSHhD7bJsDzyPtRwGldZuBFo1Z8OpMIOuVqeFpks+EdkpN2v4sZx/0f68TvI8SINqziC81hIJPAGSQ5+h/izC1fqg9ETN59KvHTTGVegrhOSkCFWD8gVDJzm5/apA93JGyXzQzu3Z4OU9950I6CMZh06GIHaFD6OK5nLuU/d1oRrxy/f+2SmlGaDoqHaAqkdMZ9QbezpV3XM4k7nq9RvNy6r6TWixnUUaznXxhX7CMqP89PhowY30D1Hx5+o8q8c412Puc8GnZmkhOlkyvm0SvpTJT9IigCIQlNurYzqCEg9q7lg4rF3V66WUHncu7Wg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 5:24=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests/dax: daxdev() defaults to /dev/dax0.0 without
>   operator opt-in
> --
>
> commit 1e1297c97ec7f971120dea46ce76c41dea821f58
> Author: Sourav Panda <souravpanda@google.com>
>
> selftests/dax: add devdax_discard tests
>
> This commit adds a kselftest for fallocate() hole punching and
> madvise(MADV_REMOVE) discard on device-dax instances.
>
> > diff --git a/tools/testing/selftests/dax/devdax_discard.c b/tools/testi=
ng/selftests/dax/devdax_discard.c
> > new file mode 100644
> > index 0000000000000..4fae31b186d8d
> > --- /dev/null
> > +++ b/tools/testing/selftests/dax/devdax_discard.c
> > @@ -0,0 +1,250 @@
>
> [ ... ]
>
> > +#define DEFAULT_DAXDEV       "/dev/dax0.0"
> > +#define DISCARD              (FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SI=
ZE)
> > +
> > +static const char *daxdev(void)
> > +{
> > +     const char *p =3D getenv("DAXDEV");
> > +
> > +     return p && *p ? p : DEFAULT_DAXDEV;
> > +}
>
> [Severity: Medium]
> Should daxdev() skip when DAXDEV is unset instead of defaulting to
> /dev/dax0.0?
>
> Because devdax_discard is registered in TEST_GEN_PROGS, a default kselfte=
st
> run executes it automatically, and discard_reads_zero and
> close_preserves_data overwrite and punch holes at offset 0 of /dev/dax0.0
> without saving or restoring existing persistent memory contents.  The sib=
ling
> test tools/testing/selftests/dax/dax-kmem-hotplug.sh skips unless the ope=
rator
> explicitly opts in via DAX_KMEM_TEST_DEV for this reason.
>

v1 will have this fixed

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130012354.18=
94611-1-souravpanda@google.com?part=3D5

