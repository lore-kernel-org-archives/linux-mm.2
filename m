Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74249606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 00:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rz0YVJ9J
Received: by kanga.kvack.org (Postfix)
	id 5DC916B05B2; Wed, 16 Dec 2026 19:40:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B3E26B05B3; Wed, 16 Dec 2026 19:40:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4CD076B05B4; Wed, 16 Dec 2026 19:40:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DAD306B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 19:40:50 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 6DA971C1BDF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:40:50 +0000 (UTC)
X-FDA: 85551619860.02.C0C6647
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 92604100012
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:40:48 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rz0YVJ9J;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797468048;
	b=6AUIqOGXUG10mw/CBCMa8Il/gXLZ8ttzURF7oJVqYUFg5+JLr1WS4Ie8DM4kglgpLBd2De
	QxezV7jYib4lzu2fr3A1nE72vDhOIWZkq6uDmUj3SGxvSSxnQfaAxyoeMdymsAlG1SKCCE
	jrV3OKR5dNnALngUtyVWWOtMl9wEzS8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797468048;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4YkGxrUnTYBsSVRbfNV3JkugK+sFPQFeJEsal2TBxCc=;
	b=cxVGA8FGiHparSi0ijKy/AoW2kdh0H2Ctb4exAYRkZ6acKREmw6Xi6jWfdrvQrYiECgLfx
	Txqy2WQi68GEYw2N9khiuUHEN/0Qkd55PVs47oFwXz7mHwU86rPvQdo3ykbdR1ymt5isG3
	+y+p3umDgvzv7CbbLIczv7u5DhAx7Ck=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Rz0YVJ9J;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of baohua@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=baohua@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 21CA661D46
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:40:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCC311F01569
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:40:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797468047;
	bh=4YkGxrUnTYBsSVRbfNV3JkugK+sFPQFeJEsal2TBxCc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Rz0YVJ9JpJIol++K1vipT0pGxpHUzfg779PiE2qvREmLYWBCpxBFbTr3/3WahYUEz
	 dJa0O9dglm8IQEqAjxiXdKXqmTyySfveBCnxP7eEIjqFcGve5q1wu94dwpEiz/TsDY
	 VhgS74qSCXuOLzy69bjAsC1yBfHc/ANALf9gzQs86dJV5uWso5/FZ+kmJv+bfL2+Dr
	 mEDnwBCDO+0fhwLwOkuFC8doZOukZedXuN2UIiRpg7g8myGa5ct0rKHGcdF6mwVb5j
	 EF5acBW+H+iXdsVxKak0sHV21FNyNh9BLHPMh/ShpT3meKiMngWkBiqaJqNiJNMMqu
	 juk5qB0b0qF6Q==
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94de109e147so28099185a.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:40:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH2oJHGP2AUF5H8j8TPH1mbIWmx8kAtiBhC98I50lCivml91ndZrAx0o//AN9aOsHIEUWBBbT1T8A==@kvack.org
X-Gm-Message-State: AB4q+uEAeBbTsFwz/SLYAsuK+eUvc+LDcA946trBzbg+zW61jRFSqS9t
	pFynnSfXOeQzavPBu3THZ7nDHhM/kKIE4/1Cy4vzQxwt50pbxtf2hutko3fhL7PeS4TDIltE6/j
	pN/FLLgXaucI/tWHGJoQNppmtN6A/c9c=
X-Received: by 2002:a05:620a:29d3:b0:94c:a370:37e7 with SMTP id
 af79cd13be357-94e6d544992mr346177085a.23.1797468047262; Wed, 16 Dec 2026
 16:40:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 17 Dec 2026 08:40:36 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wZ5mp7Uy=00QfymsYPei46CBYhk_owtDVBsECGzA5LpA@mail.gmail.com>
X-Gm-Features: Aa3M54oM7QlfI69jQJHVb9QMEezIFuS9eoLZzWn1YMIwDCUtInpOAKFhZbynjRo
Message-ID: <CAGsJ_4wZ5mp7Uy=00QfymsYPei46CBYhk_owtDVBsECGzA5LpA@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 92604100012
X-Stat-Signature: t6eronye5wnxh9u3c1dnj4z4m3aot1xn
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797468048-836783
X-HE-Meta: U2FsdGVkX18f4gY780MzITBH50+L81+yFWYYPIuI2dzAUVQZ2Z93QjsDg3Xf6l62YDBDBvlZKCEHWuQhUjNNPQbvHK1LDWGBoIWs9SR3KIKYC30I4KnWr1T32ij5ty/ag7mbiFv72DHCZOdHd6BLxQoYEPfopYRuRfuURVuiY/vd4oocqiyQmywwRa+umzFt3XvvS4nf5eAbF0AVakpVkqfPjlOlwcQCN9GofALTkl/qjq0fHxim+1ScpzUeEnFaCX/VYfSi8UFvn9GEj43XKnDYd9yDocn7ig4t2BIuw98Y+k1/075zTwU5bOBJDYSel6uqB9eRBOaxYtzwfnRMfa+0xhe3bVOTSD1U0ElAptIVC3qdfdWJYtT2vVXti1zsww/DfkMiQ+ulp+9GeKWgVpjPxMHAkO6GifOHkAA8tn7GGKd98mRLo2rC3Svr7FSa/f2CyQebUwnMffOA9SinFzvH6bJunHx8J4TZxKBOq3tDwx6717FPZIDG2D4NHFZFj6Wb+lox78PVNTHTdn+3u+klKGHRvv1lY5ShFOPPM4KteKUb8eqDlx81O8jZWQSH/p55poso21HE/ZTcTHZcyxe/UT+YRA2Z7+gFfLnN6bqrxIxw/MjXO8seUfN67n66bOpdiJIgDN12FLlvZxXP+onW3VrfRMsplNrYDrp2OnayoAU7W2aVllKBej4zyFTfZrRYlVeYJbVejeNPtw4QeNnv1Wj4r8BmRNrcbn5Mn+aGiwu/3fkwur4U9gdbJ1DZbhKFUj+/akV+b2LtvuJmeMKH1loMhNCweUtQjDlQjp85sL7XXg1FOmQNmGPVJMV745lX+siy2j+FS0/ArinNZZ6x4naunJjZcDCZ9k4NHdxzkcVX0Sc3TKAJHmKnSOB5ugQ+C282NRkcLU9QGPnHDEWbMQZRp4OfQp3am674RY9bkz50W/Spy7r1jX2BdxjKYoGK06eVCUN3EXeNPOI
 rnkKGbMX
 XsR1EwRgNVb2605tWc8GhPt/SxKGnRU4SXkYCzvpg8hFaF+6QrbSDtKuX7Eg74c+el2MdBw8y4FmhSfGe5OBrARmee5hqi38mG1MQZaZMoHOQXES56QuqN6RSuJgETIt74ljRNMbimJwlVigsOaHpivl16BYTe8q/1lBN8Z+ONjUm8+GiZ6A/sw5ez6X6JLB0HxAauShAAZAqklvFJ317THSqMFc9/iU1eRp3tG0MfHQj6zWGjjHhzsZk0+jhXvpQVd6Y3AOr7bU6y7btQQZnjtn4mcd81CahGpx+/42+SQCq/0EGNSDauQQFB6SEZjTTK1wYeRfHs5goLhz5nqs/wILZdaPFRxJDaK090BDoPZs2PO4x7pen621ft19P3uI/fWMW9xhRze7rcxOjFjtHVyLGif1pZZoEjSYVAV/XaQwJhOiSXsDp3Fr5NoYJA8/ogToZredziCXpKHeyD9hBIM8nidRnuZKeKwpA4g9cWWK/hf3tGUIN6/RVFh2Kw0ywqxx+vsfKMNsNvhtJTuLuLQsJYdWGV0CriWnZifC3BsOsYifZ7zD+lSmVXDbrIFLuSlL8oGLisya3DyM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 4:42=E2=80=AFPM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
[...]
>
>  The batching framework established in this series allows us to make lock=
ing and
>  bulk-processing improvements in each stage of zswap_store(). One of the =
ideas
>  that has shown very promising results is to replace zsmalloc with SLUB
>  compressed caches and an RFC will be submitted separately for this idea,=
 that
>  directly optimizes zswap_update_entries(), where compressed buffers can =
be
>  binned based on size and bulk allocated from SLUB.
>

I think a major drawback of using SLUB might be the loss of the
compaction capability provided by zs_compact(), which allows us to
relocate compressed objects to reduce fragmentation.

So there are two dimensions to consider here: performance and memory
efficiency. It would be interesting to see how SLUB compares with
zsmalloc in terms of fragmentation under long-running workloads with
frequent swap-ins and swap-outs.

Thanks,
Barry

