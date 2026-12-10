Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C369606A68B
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=pYMaejdn
Received: by kanga.kvack.org (Postfix)
	id 72A4C6B07A0; Thu, 10 Dec 2026 06:50:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 701956B07A2; Thu, 10 Dec 2026 06:50:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 617F56B07AD; Thu, 10 Dec 2026 06:50:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 3DAD46B07A0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:50:06 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C1BE01A0679
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:50:05 +0000 (UTC)
X-FDA: 85527904770.16.693EFF1
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com [209.85.217.45])
	by imf12.hostedemail.com (Postfix) with ESMTP id C960140009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:50:03 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=scylladb.com header.s=google header.b=pYMaejdn;
	dmarc=pass (policy=reject) header.from=scylladb.com;
	spf=pass (imf12.hostedemail.com: domain of avi@scylladb.com designates 209.85.217.45 as permitted sender) smtp.mailfrom=avi@scylladb.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796903404;
	b=eiK9tW0SM0LYsXsaPaDycqAJlozusJpIu8nTP+N67mluAD/Lh78mSVt4Tq/xeEdtmVUxfo
	WENacvHOARSe5KzWfGJoEdK5Lb66YalfSRWfB5NHcAN+1HPeEOTgbENDIKLvEPCFk0wOnx
	NQNJnCcrUeTbip+nlBAwO1K/O9gWOQI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903404;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=;
	b=JooIJ4+RhZtHt0LOkQf945qwtjij6LMw7zqt+O54Q59SlyPi0veQywsEOTDzemDDCJcMxa
	XVOqPgI8tXzc/9ViIIrTqXQ5MkkmfJMtjIU7X2VsCTw5ItzlVLnmZ2dr/Z1TEmPPF6+elc
	mRMcZRxg3WAMKOuUPRxzaoA4QVdX8ZQ=
ARC-Authentication-Results: i=2;
	imf12.hostedemail.com;
	dkim=pass header.d=scylladb.com header.s=google header.b=pYMaejdn;
	dmarc=pass (policy=reject) header.from=scylladb.com;
	spf=pass (imf12.hostedemail.com: domain of avi@scylladb.com designates 209.85.217.45 as permitted sender) smtp.mailfrom=avi@scylladb.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7cc53938a8fso379758137.2
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 03:50:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796903403; cv=none;
        d=google.com; s=arc-20260327;
        b=jW8AdKCczwwqkkP7JqSH2UGBwlTJhk3ZTZv+kf4pQtUehpRFq+soGGO5fKRukKoqvS
         INQ1Xsa1xp8loQFuL2uvYgkHXAji70sm8Gzk3qo3Lsjv2ql9pETX4yfsXTQXUByXFNlw
         r199hhh5c+w0v9xdFT0Y4GgEIlgwX1ElpEv7lgcCN775SxsGkRTuUFQ2AgGpdoYw6VsT
         zAbxPYX4zQhsgKXdeguR8SsZoQTKpOI4UVogqs2qiM0vTaKS7ksQAkmO5c9HuVe2Mwcb
         Pvz7sr6nq0ddfv76vd1BdJeDHpo9RpdTs6HCXJR5jMPGl8r2hRWFHPB+ygdEuCZ1IXRe
         6nDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=;
        fh=5DuGZ7g692HqDkNsQbW6eVo5xI4pk1eIjsx+dNdvFgQ=;
        b=WLX6XooYSsOfA72/AERuA4ZStR8XtLFSNT8mHAx/Cc30y+H5vdqFVcucpzjDEFCrJQ
         OXV7Fxm3DuTKkM7rx2xo66PPIgF5sHE6im+9xzxPo3Hckelu+vNiTLkmYleuYWBMfXk0
         iSpqp24KIWE0PUGLGuRrRuSSMEkIM989xp0jfePcemgxMRXjR0PJrXJdiLNXyUIu6I5R
         rq4M+cO9s8l2V9Kiqjc8Qf9KxCNf7bDadZTG5I1rKQWJo7w3+xRWnOp1MBBtEU2buqT0
         Z03FlQYoLFFetlqTdfTzdq3hr+Qs9s5MmAdIihSI0fLCjPaRkFRzHegPFYFlJ0vlFbGF
         b0LQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796903403; x=1797508203; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=;
        b=pYMaejdnWLEwHKe1pATxRciGfTRLA1FhKRLd3dyQrbd4iWbL2P6Saf35qgwGHUwCAM
         tOL83jsxB43GhD3LY9B/DX3YHvWQG9hKRW+zDNLK4jRF4BYEXTRZxOtRLL0aowbry0oc
         mCOlWE7lb/IXKskKNZ9UKMQWMGPzYl/ZZptWRJxbdHl70JkZQNQKWwdKGYB9193tWRF+
         sKWSVvO500Yv3ogIxbqDh3h9h0tzHPQhyEmde4Mo977NFqqGBsyLpRJtpAq1lANSmM7R
         W+GeAI/zzy5VRImQOfj482XWVfe+SEN2resjw2CvljOERAWQx0SB1fQILGFsG5rR8aR4
         QcUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796903403; x=1797508203;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v+UL2VklzEdHIgLUQwOV/jOYsTM/QsS1rlBshp9qPqE=;
        b=Ja1s/qd44jDF7s9ccoF2xDhWKpb6iu1joWlhVaQI3T3OjKD/q2W5J/+kkUCiNmqzy2
         /q8KWgGJsfurqcaxsjVpu/37XQ6qcXqq7YrTsdR59DP2lF2ZBre5p0xujA8T3HVXr0QH
         wsj+st0R3JqK7eCJsfxtwIRcHKxBu1+CHg61y87YTxHW1MIDAEM3VFcr9oOrfvEjKboU
         jOKYFCXDXdrY8m7o6erHmiHXJExxYRDbn6KLBTfxwfPB77ylBApKyEzRM8QhZjpsF+DF
         St8ZLfPGjUKTG890X1twqyaWv96vtG68FYdRPr/QCEdiJnhqHtQc6xoigSJ8dEpUXg+s
         5Xsw==
X-Gm-Message-State: AB4q+uF1N3DNl3sLLA9kR9ubwzfQQEz0iP8DJFu/rUijSCt2vnaQOojh
	F8ekc6U8jzaxtNc+uV5owE43FGqBAUmfJXOYnMIhjg7l/Kpp1gDFIwzt0rZkQdmiF5MhGFRBpzs
	SoaNicngI9pGohLsILOwARj+GLHH7SGFPAN+LPfnJRQz9KwKilr9X
X-Gm-Gg: AZFdTZfs7CynYM8iSMqohVeLqeOWpstAcu9mEPmrScvVTEFtiTR4Cdx/366H9ee7MBh
	i8UbsS7pB2xUM0gRyfcQI4rzaOkkd9HjjOzgYHHDQ3jjJwUuqLw6yOowMcfGcufbQdn7EehOxTT
	40Ihi3QZPn1MicHgIgJKmCE22/464RWJELdKO/MiYCD5usK6mdAeOo1ojyc+lesdKPekbDjjmlc
	mQxCoaSUvQb3t4yEs4z6aQUV7cVLZFINGczo+eykKsd/wK7XmhCvjBfjqmGUzC4FeF7Uu0KmBJ4
	unSh3wsxpOTA0Mnkp/a0Fmu2raJXMLbjqozKdgLxFabHT1MgPfhRc7A96cHEoN2CfKv9N3y4U93
	DImClDyU6NlBbq29hq7B+eHFOMh+GcaTMZoijCxxeb3Pyu/i/crnCmPn+XWXxEReyTtPoVzjbDT
	D/wB2xu5dAJQ==
X-Received: by 2002:a05:6102:32d2:b0:7db:2cf2:cf07 with SMTP id
 ada2fe7eead31-7db4902c82amr3247063137.37.1796903402488; Thu, 10 Dec 2026
 03:50:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com> <axqQpqETfz0db_qO@kernel.org>
In-Reply-To: <axqQpqETfz0db_qO@kernel.org>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 13:49:51 +0200
X-Gm-Features: Aa3M54p3KWAdgkR2CjxDFp9rvkQ5NKV9iewijG3h6_mZkTNe9TB3fgXvq2_VbnI
Message-ID: <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: Mike Rapoport <rppt@kernel.org>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: gg3z7s9twttqn6eakrdt1u3ugqdyd4qw
X-Rspamd-Queue-Id: C960140009
X-HE-Tag: 1796903403-505727
X-HE-Meta: U2FsdGVkX1+T5TDZ85Mu7lwJMiPdMvkCpo+qdZEmsWDZh97wCdpq2Dug9LYvbEiC5Y9r0+xhQxRCSJdH8iksymI7fS8ISxmwiApBb4Av8oyKt4tdLBOuInV42NGet0arwgJgM4DnIZwgF94mOoKesZSgre1IZ/uHbxWT1Rwo4Y1ziJB4jA6Yuaa2XVxl+ltQ4BFXwZmu3+XBrCx+1zbA0jmgf4kNViHNBad45AksJ7+IZxJAwU6n3y0mKghdUMEPPacOP7XJrYk/xzLTvIwCKbEHomRTQc7LBJc0GJDonVzMxaoFwjVDiZXvi3vTZa6pcu0yQrBlbpBymOWPrW1klsw1NChDD6TfPGrWNieCXT+V3gyGmUzYIIiKLqjc+hfq+4C6+LTAJAK6g4nTC+sL+m4rGMZrPZOi3pgIsJ+BKc9LZYe6nKC42oH0G72QtBUdCDWmrrynpD+5Em70UOau9RrAjyEJEqxDh7PnETzLMkJNUumrKZdWvrhqgqvOEqtL3v0Y6uJjKR+QZ6X/CTz81dFtYX6eSi0jeorgNqGWkQ2BVj5R49qwjDeLAQyFfAUS1yu1YTRPJ+sLTpy4EkY92zlCeEczHXjVW9ARc0h9+OYWX9Gv0sF3e6K63egSj0pOpgi2wwypporsmYyuMqW0lk8fWosf99dkBdLJ/gQAguPrme8pPX1x/9/QxD50nUcvFJRu/J5TkWwyhwZrV7O1yLalwQfYVeytkfU26J7te3gyk31MvgpzoLfa0+GpSNuBsZQjCrEzivtWzNiI5iyyg0qRp1+jzeqbN3R0YXlpLxZppFrvvR8tQfRqug2Hgeyy+/zXbYF8kAKuAdFGl9GHfsMIyvjEWZ7uAvLEVtHTMEQEGliuLHnTGeCI5KFtvGN/LrWv2TXP8duBFCyznKW4y2x6fs4itBX6Yx4za10/hVetC965rtgNjWC90KOOxzKkUFYd9f2t2URsAb/CsRo
 QnfQUTTx
 fTwAPsHxbeMhtna6Wml8G01ytySLR8jfsvmtlhwCwNI0QAxkpXwyY2RWRlGKocLPh4qu25bCw7EcuEcO2KKRU7XNKDpt49IJ8w7h/ydEgwwVGq9pGnUCqXN9q5t4qD1+9sMYOb+GF8ftGS+sxLnjv+qGr0IlBTYpVs8dnYjKz0JIpZ8VnUTi0B3HkUwqFlfEJWCs3S5rvjqR2A9FmWir+IlJ1ZP9MUGVLmoRp52FxyXu/AFqlvV9KQxMWOC4SayMVRj19nsc8Dx/4eO+M+hcj4C6WmFK53j5D5OkSS75KfhT3d9eN2iInVqAjRSHCyS6FkLneVPl7of3MgiNW6iszeEPfY+vzl757Zfsl0iy9vQecNllEfcFm8R0g6DhuCaM2JL9Xob72jj9ey7cpDuHkVKuw77gJR/TpIlFC8xLAP1YPkXUCBCsHMe9MP+qF9AIm5QAlHCy9iFJrGKudIqOZKFVSr5ZFoRCJITezhAMsI7bF5UpE67kbdD9uCsKGWl7U8Xp22F1agZuijqjSz6lKQJnEUs2Wv0CYsHDr4QirfvHLeU8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 1:44=E2=80=AFPM Mike Rapoport <rppt@kernel.org> wro=
te:
>
> Hi Avi,
>
> On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > KHO requires a bunch of memory to be migrateable. This conflicts with
> > applications that preallocate and mlock the majority of system memory;
> > they may start, but any reserve they leave for the kernel will be
> > shared with this reserved movable memory, and OOM will not be far away.
> >
> > Since distributions are moving to default KHO to enabled, add a way
> > to back off without resorting to a lengthy system restart.
>
> They really shouldn't.
> Which distros do that?

Ubuntu 26.04.

>
> > Best regards,
> > --
> > Avi Kivity <avi@scylladb.com>
>
> --
> Sincerely yours,
> Mike.

