Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27379606A321
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 11:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ad0NYqWu
Received: by kanga.kvack.org (Postfix)
	id 36CEC6B05B9; Sun, 27 Dec 2026 06:20:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3450C6B05BA; Sun, 27 Dec 2026 06:20:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 25A856B05BB; Sun, 27 Dec 2026 06:20:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id ADAAF6B05B9
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 06:20:21 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 2767B1A047C
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:20:21 +0000 (UTC)
X-FDA: 85589519442.14.6B3EAEE
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	by imf11.hostedemail.com (Postfix) with ESMTP id 2CDE340002
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:20:19 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ad0NYqWu;
	spf=pass (imf11.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.47 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1798370419;
	b=optAxqYFEcDjNA5cstmIItljryr5Hpm447gdLfrPIi9zndgXt/hplIjwBFrlwaHSKockB9
	k/pbCAAJFTljNCC2cbhejM2uv6NnixgjdQCpW6Yq0gQffOCtn6K9PZFrNgHmb7llJO2Rnq
	sD3FuGydRPbqC7pGXu+fpu2JUHi0sHI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798370419;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1KpgpJC/TVHwIcNpnyE/qjxDrUPwMF99XJQZmw1vjHw=;
	b=V5LzDtrSH0A1ky+6qZBDFS1fdutphzEUShiMK9B/nBDN4N+2ykAE3JpiiJoEY4rqq9VfZw
	15EgCOvf8W/xQOukMHA8t5YhnXNhFsZh3YLWgiCNax7VPa6+om1YD1gC6tkUI+CGuXnqc+
	rK+1uxd/UwgO/W+fMOc8qhUffyMJJrs=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ad0NYqWu;
	spf=pass (imf11.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.47 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c5c1897e69so2476713e87.1
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 03:20:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798370418; cv=none;
        d=google.com; s=arc-20260327;
        b=DduQbBQI2rqp0jozPzVV4T6XUaYEFA+YTfC1UAV2rXQBylyDaku5CWhy9WtT2L1j6Q
         yWQUVf/aNp2dQp2W8f2u2KAVi2fh+37m0gGwMFtv7To2drkaFeFZLiScTkR/X+tbcRmf
         jysaUaohauS4mqFWc8vJkTRqeV1UfnhiJwHHnj6V/GjfelLzj2NeP7q82te/6Ud8Ve0Q
         uEYkIFknbBkFI75t3B58eW+KRtX9GO1w/bzQMYmBzoJIPWzjM8Glf1aCiXASfi8KjyNl
         70mQjzRvsHqwC1bqGtt7dS5bPxQEGdfkNe8tfPwkt8HPy7bmfP4Iebj3rPQnasesBJZW
         ER2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1KpgpJC/TVHwIcNpnyE/qjxDrUPwMF99XJQZmw1vjHw=;
        fh=0O1OfybWrUNh0A38NcLqHRU+QKEue8x+ggD09kme0ss=;
        b=d5xOGREm+YlDF8w3+Hvajlhy3bpNTzpreYUqnO62tK0NZnO9sYOMdmGbqP6/S8CBUk
         8xCkc45DhY7g872W0uN8/OWPdmH12oS0UF7/PVVWD1PhLQDhRKkcVvJT764X2h674c4X
         S8nOE7a1hR+UAtTPjSmpbjPklcZSVYaytXL57SHeuVY3mxzX9Y2iB9qgYVPr/uRri0Sj
         QT8/+VRFOIGMRWDGzE0I5X4RGrCAvGYdy3v5761VnSew51QYbeFChOUsZg8KaTdg2Ucx
         kCeUu1sbjd6iwIU0NjRS5T4lkHnVGs1BA8KOhD3wbYUPRp8APunKGNB0J1E1ZwEHcZ/e
         CZkQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370418; x=1798975218; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1KpgpJC/TVHwIcNpnyE/qjxDrUPwMF99XJQZmw1vjHw=;
        b=ad0NYqWu5Ms9OBjBGDkKh5zWXVf8XQQeXv/inXF7Z9qNRrGHYEKMmgbwdIJviTDQb7
         oESrW6YURKj0pCfMWiO+UmiYjjYorMVEK7GF5UkajxG5koXru/6ndummM1EYTwGndxg7
         xRWzfzqa6vm07JHUXeWfEecHHrIT/b68evBoLiHA3KVkx5FimIySjO8N9qG7jQHzK6IJ
         Tl2XTzSRElL/u3X1rintIo0pihXHbNLH6Bhfwj6pqRbGfK40YKPBqj2joUN0Bvmbz+04
         UvHy1kZ4wW6xuS9FjJDKt/MQGAY3RseuTTBJM42UtjXsz7TABarWezsfgQKbs7tNXaGC
         gzgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370418; x=1798975218;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1KpgpJC/TVHwIcNpnyE/qjxDrUPwMF99XJQZmw1vjHw=;
        b=dnSsI9JpKeritrdI6D+aBOc3Ac78XAVSOPIy3l+9rD/aIw4kHa+kjIGMQLld77/pij
         +qHzFqZNEKTcnZtUDGc+O/AYKiplh857xrx7PYMZgTv8iUqTwmMt/N3InUus77Y5Vdj2
         i50KEjwnDi7yOI7MgSyEe/f9jhfuGk3+gOB9vXydoRM28KuWcjCUx8twBn8WDrGUHPQZ
         3+SYMmXqkuvGmpFVzcbSCvxZ+cqkw/fpoynfvuKwVNvfvgxoIddLxbJctohPYcmHgKhB
         U1HN37d04dRyb/J4MhwYqSSQaUXh3vmUCkYUuRQGJSvVLoFvjwbJrQw7L/tI/c2ZA/uQ
         rWaw==
X-Forwarded-Encrypted: i=1; AL+hErFr82zLlZHexL7XVDVdFWrnj8xSDSy94WglV9ZmS4JQQD4ZqxImjZmKsT11f7R3ALI14RNLKXQbKg==@kvack.org
X-Gm-Message-State: AB4q+uGPvEw+7z/k6lYxGSNYLsbm1Jq9YntEh60jIexO88PwJ+E/9Ttm
	Y9Qx6Ua9ImdgdI5tAX3xxnIMD+CLiIRfsU1ySNCV/bexO0c+6RcNKnSD+hnDkUUdlHZNds0JtCW
	nCC5/ztn+eOYkrw0LSlA6j388Yg8fUTY=
X-Gm-Gg: AZFdTZchfVACNMeZYs+JmBf2QMgDzVipOIKuJXNTcxI3NzeZcIYrX0tTUMbSR/O9a72
	44UCG+2OAocbCP4RMngHv4yqS6DVyM1wasrgo14cPiecdob7astqC9TW+DfFCMWS9D4mr0UqvT+
	ZjVnvfx0uo7MSdxnagoNGkf4PldBVSXVsdU/dxcTJXhBPPvdsKW9Qbddo1HXkYccUX+RpMjEEYb
	rVSrhfQwJPyDt4dnDXSdFMWeJnTddFntPK5XWeTF7FBGeqCjcAhWdlZUXS9Bv4G1VdsRybfXsRB
	Tjar9vexCmJsYJB1uNoqM5hz7FFyPEzJCj7puEQJcfeUBORnBNT6+3kLbsKePaELMEuD/uRsCiO
	cmpxXkncgTpIZmE+D4+43kR84oSLdhi7ughfpAyNLQ4KBC/us1Odc8I5Rr4WMxr8L5lCr+B5ybF
	ie6/A=
X-Received: by 2002:a05:6512:3042:b0:5c3:a80f:ba1a with SMTP id
 2adb3069b0e04-5c5a3d00d2cmr3812194e87.23.1798370417487; Sun, 27 Dec 2026
 03:20:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <20261221064238.7333-9-kanchanapsridhar2026@gmail.com> <sashiko-outbox-283880@kernel.org>
In-Reply-To: <sashiko-outbox-283880@kernel.org>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sun, 27 Dec 2026 03:20:05 -0800
X-Gm-Features: Aa3M54o5hsR58fKfEQeYtbYs-CrLBGa4rzASo0ujPZRqqItDKDX5cCcytnQsV1s
Message-ID: <CACpmpofyE+B1zE6EXx7eBieiwV=s1AYS=zb_gaLLE3vxsdnJsw@mail.gmail.com>
Subject: Re: [PATCH v8 08/10] crypto: acomp - Add trivial segmentation wrapper
To: sashiko-reviews@lists.linux.dev
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 9f4agfm1ji3i437h8o1mt67amezdhirm
X-Rspam-User:
X-Rspamd-Queue-Id: 2CDE340002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798370419-210902
X-HE-Meta: U2FsdGVkX19h4S8nQZ0KoDZxBysIAwWwCZciL6/LEXe2NWzPvj7k80h6klZBfrKtL/KMDJYx3eq2qs3EHDLEH+TZ/cItK6hasfT3xxa4l39NQbWqme+iAg7fz7/72HL63uc0J1OP3P7lIfLU8NyVPrzB2cj/wAya9Y6hEzRXxJ4UXXVR/1JH9mO5ci50/pOzE2jO91DlRSpEGmYjWScQp+w1TwabpsVsfaxT+sE+gnyMx6/qQYj+HdSs9ico2zc5A2svQ280z6htewaDg3zTAgLOYTjmgosmpfxmUIAKhFiZ0ulkTexn3S4UE1RztH+u5CfzWjeBvY1WcYTf4TJIomKqn/BQlvWxm6oupJg2CNp1ta//jFQQMtcQQaej7B/UB8bkD6YvML3+iIA/G0Z2G8feCPNQ7LfXIy5UBnYf2Qpd39arY83J75iyByQsEMRB7uK9cjJSG4LiszqOGkrLfd8BMmGdTUURFKSFh4W5y3ilX5ReRh6fv91kVSmk+MQ9UQmtrYatGWl9FgzwkIs5x0R/M38NTgE6CsDOBL19e/2eKLSHEkqLtYamqQovBwTJFnhwgON0eai29V3BEcnK+sdm5yM6kVFWSTC/9++NkjZafLGV+Tky7vJmE587Wdoh+frdegGMKrARvp5qirGajTNQyH/RN+Q6rsPJqp2aN1ES4btjvXU9f5EOgH0JSC29eNVFPzmAphNpeFWOv49kzVWzwjMtuubug+sk8KOVe9sOWB0kvh5jDZSYZHz3/XpJaKYXJ3BL1V+We7XQENp1TEKjmB4TVVgcrteFmdNI6Vv763ksl/pqMB7xJHWZcWQvhIMGI14ZfhLLVy5hI+uUPA10ctbH2MXfjw53KkgThRD7bEqWClHHBfVEgdwb5ETkfy1v2bAvYTAVsfqqYZHKQDXHii3/8AZwb0XDz3DwQaMTQYk+Tkd7d+IinfzlrpO4eS3LxxbSCI4jlD3xXdp
 m0ZlKhgA
 xaq9JwraCpkrWy+aAY2ncU/OWzOwSeaXqggBcoWlCrJHQxT+tzsNGV6lXeKIyx/gnKX0YD0PHaIg3DrKpfPbv4OIafNsJ59TuciyN/1E0FLgNQlqkfxjr/bMD/sshswQi7M+9Y4Uorg9OSOUVW4D8vmSHjvNFfiBwtHgUJRcgq5M48laII51MzoKIjLzTMwKXL1TcVCQhQlLBy0HvFMPacd6f1FcDMGBYUSfv5AatujqiJJJ5W74yZ+KD0fHYRfRn1g5fLDX/IZIAU9G2aPwDzjppcrRfxLTBm0aKkowo6EiDhRZP1yHoAutlxFtsCgIZ3EcAIV8xyDhkbqITOkT0NglMxF9kbE8KxXqWCAmaSPe4nWYoItIjffwSupjV1X8ygkxxc7YPf8NzCdl44BTPzKtLzlEWQQxY33TElV4g00NGhGA4T1k+sLm7xxI8svrYu6vYTYzXZ8ip3O967KfmepgmD6s63e8NdiWDheBCxrnKDr/qfLzIZyWnBwT2Wn1Lh7I3ET2xoEfqzOtMhswRq08z918n8yy2U5Hgg4sVNDll3Vor6pyHmJEh+OReVopCQlmoyJSrD3LZhxgcBESteUBn31pCdtVbR6Nr8gN8KURDx/Ng6uBSKzRX9LMR435Xvy2Dqg9fE40ZFcKu+Hop7WuXXXlhtrBLk88jSt1vdhu8P086YTY9nj7ERhwag6ZGdZYfB/yl4r2rbBTTn8JERHizsRBEBLovSiOe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 10:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] crypto: acomp: crypto_acomp_decompress() bypasses unit_size
>   -ENOSYS check
> - [Low] crypto: acomp: unreachable unit_size check in
>   crypto_acomp_compress()
> - [Low] crypto: acomp: missing header docs for unit_size dst sg->length
>   contract
> --
>
> commit 390048f460d23ec1d6fa681163e19fabad09e563
> Author: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
>
> crypto: acomp - Add trivial segmentation wrapper
>
> This commit adds a single-segment wrapper in crypto_acomp_compress() so
> existing compression algorithms without native segmentation support can
> accept a single-unit req->unit_size request and report the output length
> or errno via req->dst->length.  It also marks the fast-path helpers
> __always_inline and adds a unit_size check in crypto_acomp_decompress().
>
> > diff --git a/crypto/acompress.c b/crypto/acompress.c
> > index c8b4b8589769e..738e7fcdc955e 100644
> > --- a/crypto/acompress.c
> > +++ b/crypto/acompress.c
>
> [ ... ]
>
> > @@ -269,20 +277,68 @@ static int acomp_do_req_chain(struct acomp_req *r=
eq, bool comp)
>
> [ ... ]
>
> > +static inline int crypto_acomp_init_dst_lengths(struct acomp_req *req)
> > +{
> > +     struct scatterlist *sg =3D req->dst;
> > +     unsigned int rem =3D req->slen;
> > +
> > +     while (sg && rem) {
> > +             sg->length =3D req->unit_size;
> > +             rem -=3D min(rem, req->unit_size);
> > +             sg =3D sg_next(sg);
> > +     }
> > +
> > +     return unlikely(rem) ? -EINVAL : 0;
> > +}
> > +
> >  int crypto_acomp_compress(struct acomp_req *req)
> >  {
> >       struct crypto_acomp *tfm =3D crypto_acomp_reqtfm(req);
> >
> > +     if (likely(req->unit_size && (req->unit_size =3D=3D req->slen) &&
> > +                acomp_request_issg(req) && req->dst &&
> > +                !crypto_acomp_req_seg(tfm) && !acomp_is_async(tfm))) {
> > +             int err;
> > +
> > +             req->dst->length =3D req->unit_size;
> > +             err =3D tfm->compress(req);
> > +             req->dst->length =3D unlikely(err) ? err : req->dlen;
> > +             return err;
> > +     }
>
> [Severity: Low]
> Should the req->unit_size contract for req->dst be documented in the
> kernel-doc for acomp_request_set_unit_size() and crypto_acomp_compress()
> in include/crypto/acompress.h?
>
> Unlike normal scatterlist APIs where sg->length is caller-owned,
> crypto_acomp_compress() overwrites each destination sg->length with
> req->unit_size on entry, writes req->dlen or a negative errno back on
> completion, and rejects virtual or NULL destinations with -EINVAL.
>
> The commit message notes these requirements, but callers reading only
> include/crypto/acompress.h could pass undersized destination buffers or
> misinterpret req->dst->length.

Thanks for this suggestion. I have documented this in acompress.h.

>
> > +     if (unlikely(req->unit_size && (acomp_request_isvirt(req) || !req=
->dst)))
> > +             return -EINVAL;
> > +
> >       if (acomp_req_on_stack(req) && acomp_is_async(tfm))
> >               return -EAGAIN;
> > +
> > +     if (req->unit_size && acomp_request_issg(req)) {
> > +             int err =3D crypto_acomp_init_dst_lengths(req);
> > +
> > +             if (unlikely(err))
> > +                     return err;
> > +
> > +             if (crypto_acomp_req_seg(tfm))
> > +                     return tfm->compress(req);
> > +
> > +             if (unlikely(req->slen > req->unit_size))
> > +                     return -ENOSYS;
> > +
> > +             return acomp_do_req_chain(req, true);
> > +     }
> > +
> > +     if (unlikely(req->unit_size && (req->slen > req->unit_size)))
> > +             return -ENOSYS;
>
> [Severity: Low]
> Is the second req->unit_size check here unreachable?
>
> The earlier check returns -EINVAL when req->unit_size is non-zero and
> acomp_request_isvirt(req) is true, which is the exact negation of
> acomp_request_issg(req).  That makes && acomp_request_issg(req) redundant=
,
> and every path in that block returns, so req->unit_size is always zero he=
re.
>

I would like to keep the second req->unit_size check as a guard before
the code falls through to crypto_acomp_req_virt(tfm) or
acomp_do_req_chain(). In case this procedure is modified in future, it
helps to directly codify the intent here that the next two lines do
not handle this case.

> [ ... ]
>
> > @@ -293,8 +349,13 @@ int crypto_acomp_decompress(struct acomp_req *req)
> >
> >       if (acomp_req_on_stack(req) && acomp_is_async(tfm))
> >               return -EAGAIN;
> > +
> >       if (crypto_acomp_req_virt(tfm) || acomp_request_issg(req))
> > -             return crypto_acomp_reqtfm(req)->decompress(req);
> > +             return tfm->decompress(req);
> > +
> > +     if (unlikely(req->unit_size))
> > +             return -ENOSYS;
> > +
> >       return acomp_do_req_chain(req, false);
> >  }
>
> [Severity: Medium]
> Does the early return for crypto_acomp_req_virt(tfm) ||
> acomp_request_issg(req) bypass the req->unit_size check below?
>
> Segmented batch decompression uses scatterlists, so acomp_request_issg()
> is true and multi-segment requests with req->dlen > req->unit_size on
> algorithms without CRYPTO_ALG_REQ_SEG go straight to tfm->decompress() as
> a single unsegmented stream instead of returning -ENOSYS.
>
> Virtual-address requests with non-zero req->unit_size also behave
> inconsistently, running on CRYPTO_ALG_REQ_VIRT algorithms while returning
> -ENOSYS on others instead of -EINVAL.
>
> Note that zswap_acomp_req_init() sets req->unit_size =3D PAGE_SIZE for as=
ync
> decompression, so moving an unconditional check above the early return
> would break zswap; either leave decomp.req->unit_size at 0 in zswap or
> validate virtual buffers, crypto_acomp_req_seg(tfm), and req->dlen first.

crypto_acomp doesn't handle decompression batching yet. I also do not
want to add latency to the existing decompression path. I have set the
req->unit_size to 0 for the async decomp req in zswap.


>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221064238.73=
33-1-kanchanapsridhar2026@gmail.com?part=3D8

