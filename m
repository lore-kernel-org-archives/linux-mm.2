Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65523606A321
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 20:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K1Oey2kP
Received: by kanga.kvack.org (Postfix)
	id 84F616B05B1; Sat, 28 Nov 2026 15:41:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7FFD06B05B2; Sat, 28 Nov 2026 15:41:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 714AB6B05B3; Sat, 28 Nov 2026 15:41:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 479C96B05B1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 15:41:35 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id B19DD8077D
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:41:34 +0000 (UTC)
X-FDA: 85485698508.11.1CDB05E
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	by imf19.hostedemail.com (Postfix) with ESMTP id B4E681A000B
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:41:32 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=K1Oey2kP;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.43 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1795898492;
	b=SH6gmWDzpF2iOg6Jsu8Ypp5oWziCzBQbFlK6bCIKx22J4Yg9LrwJfpZQAbih/CRImOkPp/
	WemgzJtaPN+C6Ma2nnYiuZlj92ES9wDqVeu4AA7QeVCvZcON+KLhzXiJqoLUtFc6ZYcprY
	HRAghGU/y/EYrI/jx/bDECVgH2gdSRE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795898492;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HMwVJ7dL1ifDT9GveOwwZwoUBpC4UVFhb7MD3nLPAeY=;
	b=PBkPya5d5ml5yFA+mxSBRwBExSZouFT8gfQ2Faa5vL0dsnpmkxvD3GOcbi6CklMAArpWcH
	ZE09xXIytyCTdIoGvrlRdmHdsU0xiXOy2rCS8HqKiKVYDTUFR7rE2dWJrFQxBMkuS9uULH
	bZeWWIw11nDPawqF2QE49lKEeGN+JW8=
ARC-Authentication-Results: i=2;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=K1Oey2kP;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 209.85.167.43 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c14470729eso8239317e87.2
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 12:41:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795898491; cv=none;
        d=google.com; s=arc-20260327;
        b=NCtPKStDjgDjIjIQkRuzXtUfOQT8uw0Li8Ul93Cnc6vFKEfRBpMdR7fGOF/OfuoSCJ
         8kGmBL4T6fYKhaobDczslrm4I9cOkA65pwTTw7opDDOFmj40nZWmYzF+0cP7vb81ZXq3
         5s0wF/Turg3LZE2HPwhgr8tW0K4PVGtCs617IQWd2tZHqyeKIUIS+unEVS4iNr3QbcJs
         o+w0hbFicM7O3mluwIIWhNVEsdCviSyORyLrEDzWV296ny7ulvIGAg5l5Cu1HulMVaTc
         Pqt7cYPDbgNKeGzKODrxr3HXXoIrSEbmT/0k5tWVVZyp5W68ga8JydtikQ9pJe1FwyaI
         3xvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HMwVJ7dL1ifDT9GveOwwZwoUBpC4UVFhb7MD3nLPAeY=;
        fh=WF+lGe1u4G2qee7xVPzmhfcqG28sFrcNX/NAJW9Dq4g=;
        b=hkbLNlWrYgt3nKpZ8aA5Kn571c441WwWtFEv8r9KkpZ7Vx7/VMjIjrQ1Pli8q+oig4
         0cBuc3AK5W0Bn8OWECHzvHQJBax78aEvv+cs9FJGbfhP1V9Y+RXgrPHFWqFd0Y3gLjXe
         EBIJBe812TnmsXcHNiojMZpE5MhD4PRqKBwQZLJzwPeVB2qZPsSzDkYWYVdNOj/CXlZd
         yFqFGhoWuk3MnQSpkn+KW1rf2CFFS97gcdZeF4T2rXqWqLhPRAnXQhq1cVF4PE3un07W
         auHds3sSkbLFWqg8rHQwjfXSV0qgY8q80gnnvYellSoEjgEkl4bt4Q3E9+gcHWMZWAf1
         VXug==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795898491; x=1796503291; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HMwVJ7dL1ifDT9GveOwwZwoUBpC4UVFhb7MD3nLPAeY=;
        b=K1Oey2kPBebQSZp8wiKXZ3tPCatUJY6QOhv6XbfRUio1HF1kBRhoBWAl0N9wUW/2NS
         1nRqs02B6jvnKQgMNacAWF0S0B+XvXAYlWOyJQGM5x5dJUQLkw5GRl08UStPLfULYE/D
         L7FEVu2NqrTrKC+S3l01ESl3nkBpnw3q6DLH5n2hLOiBw9YiKCMYZaYwnM0KQT+gg/bb
         CiO4upZpGrXBwuinzDhQNe8JtiG4S8I5qqiMc0r2FLmp9lR4IaXRp9owalDqIcX6N95Q
         MCimsbNW7T82UFQnS3Cq0rnSd8XA4TMKq0L3MlQ7D7CwlLxvGwQbQYDi/feroWW2BY+r
         h7CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795898491; x=1796503291;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HMwVJ7dL1ifDT9GveOwwZwoUBpC4UVFhb7MD3nLPAeY=;
        b=oaRQvd3mVwACgTemgLKtFF2P98UN+gr8+qEJNdJi5tZMAwmz0YlPgCy53S3C7DrYuB
         AL+ClH8uwo3+2plw8DZVlXCl4QM7b0f7zS0EDzGRNQSLAy9HO05+9EV8QzQduRxRHIkp
         SsKXIAvL5KwWhzAI4a+0dr7mU6AcxKqUCpJQsaU3WhP8Wii6PWSQgL/VOixYMRciDSmv
         TAypTvGh36bIu7f+Tdw7rQmBMo6Zk3JW1xrDjVAEWMIF1fxM2jMBNTgFEdFg4Z4hZfBA
         ZXUFQ5ZTGzOhuxOJwJGCMGqQpMXnw7Pbp8ME7RRjAd42Q1a6yjJ8zScWTcMeD4h+Iirc
         tMLg==
X-Forwarded-Encrypted: i=1; AL+hErGkzv8oju/19WUnVZYQ5mv1Tb6X1v7sWLldmm8302YgCDpDZLNvu2r7ss2QbM3s3rmTw3NafNeloQ==@kvack.org
X-Gm-Message-State: APuU4Z8pX1CMrDuxhaSBdRfbnn4kbaj4mHjocdyPTDfSYFjC7iM/g765
	hDZUDHwDtUgqlLlOtcsv/CIUoJdsTaxbPr7U6qUVHcJZH7ew9S7XpSzDetb+1hwkCV/ea7XSEMF
	TvLvoCfW7muaXIVg8IGfBZuhfOgcp1OA=
X-Gm-Gg: AZFdTZe5qQxZDIcsDQWmH1TwhZv9Vz/pzPHDbkbsrGPjb7oZ2iaEmCvZYTEc6Riskdo
	bPB7SNC9Uc2cDTzfItzEh9U45FaNvr643W7JSevlk4izZeHnWyALt8gcS6Nc0tiGngNnK1xcLuw
	FGc8hDGVw6QIziVd0uZPloVBXelqdJSNmnJ0iLxkf6kqj6ZuzCVYm048js1NBgNaUCuRZzDaySd
	Z1s5qIYEJuokS6WbYrx2OAQfFMzRmBK4I9OcUrusiKQOh95QBfmKf6kxsya68aSC3RyD50ND81/
	SAuHx7nvKCPjlcsonp0o079rnP8bjFRs0P1Go/G33C1pe86AAMUoTpigI37o8O+C3E5eKOc7kPU
	KvAkGLlYqYFIK8pJWdVsQA0tSYqAuCjptaiBq
X-Received: by 2002:a05:6512:118d:b0:5b8:f0d9:98cc with SMTP id
 2adb3069b0e04-5c1bc89f8c4mr8823227e87.61.1795898490709; Sat, 28 Nov 2026
 12:41:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261106072412.7909-1-kanchanapsridhar2026@gmail.com>
 <20261106072412.7909-4-kanchanapsridhar2026@gmail.com> <sashiko-outbox-202709@kernel.org>
 <CACpmpodxjJ3ZQt4xOsWfWQNjgMtPzKx0oGMy+mJTU1wxVWdMUw@mail.gmail.com>
 <awQCFZSSng2LLGnX@gondor.apana.org.au> <CACpmpocCqenTNv62dGoeSLP2zs-AXJYhXM-tj2cytm4zQTj1cA@mail.gmail.com>
 <awafBxDtUoIQW9iR@gondor.apana.org.au> <CACpmpocWW7pWGYiF==DupmZDB0-jETu32C3-9NYY8nssKcDm-g@mail.gmail.com>
 <awfGfqMK8FfrMNvz@gondor.apana.org.au>
In-Reply-To: <awfGfqMK8FfrMNvz@gondor.apana.org.au>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Sat, 28 Nov 2026 12:41:17 -0800
X-Gm-Features: Aa3M54rfvpKZ1iXY5H7PkX-tex-X1QEjTsDEgPTNOAO6bTrgL0ONAnYpnjSJHdk
Message-ID: <CACpmpod012iO48=dMSKOBXACwYVgiWw4A+2pjARG1qYSz=7ZJA@mail.gmail.com>
Subject: Re: [PATCH v3 3/8] crypto: acomp - Add trivial segmentation wrapper.
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: sashiko-reviews@lists.linux.dev, hannes@cmpxchg.org, yosry@kernel.org, 
	nphamcs@gmail.com, chengming.zhou@linux.dev, akpm@linux-foundation.org, 
	linux-mm@kvack.org, davem@davemloft.net, linux-crypto@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 7atpta3xh45yatm8mdqiqpuxaaq1sno7
X-Rspamd-Queue-Id: B4E681A000B
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795898492-304195
X-HE-Meta: U2FsdGVkX1+bn18zJPVxm3gU521fSv8W/CUOrqLitgknbhYsgYZGH1xWtcIxFRidi/z7qM07/Cq/Lxl+Jclx9QOZse9gvtJVjKOh1+hV85ZUfVQe6bNmyHzaJie/ASEQp7+runLage74J5STgqXlOC9qizcZh87mVSuZltm5DVl2thZAAN/ZOn1Ytttv/QhSHcDwTT2WrNYEjr/7FEQKm08VdtsT7Ks2r2lc/nDvcAbr08xP0mMVwmHOag5IhgL75lFDxy2yRBgfeu3idI2ThMPaUSd9CIzEdgw42zNLyeK3XDtCi0siy/mhcntXm5c49mqen12j3Bq2+lsMAjjVbc0tf7H8iV4C6o1uOStkG8taPW+yFFW5V9MeLXB6eFV9hHcJ/mbtItaIZtgFZmDkk4gfDk/m4o8ruUerYh9idjj/5UXIkrEJycF8YXWxhxVoYcImvGeCUTTZMtLi6XRXACpbGzhz5ejCRPYsnN/GulvqO4xCWeZuhvALq/C8xD/+UowgMjt0e7JBYCobdcN5ZG4n7b7C45LyGBncLdvQTPSvmyNSVa1wIQNPpIQ81rZG0+JZkTh3gJ0Q2NXJsz4yPEdjoCeuS6nrZuWru6WmxZUBz/8Edy/nrnqKIfzCmiJ9cknXQ1f1UgEI4GHBwreZpkOBzd+C2yYScY4Te1MRGfg6iplnQdWfGy3QY23+Ut7cOSpuztWT/Z//dKx7xI1i8AJKRn70zG+DwhlHcWeTdHFKbYZVDvRywYG8J3tF7pjZBrxKzmHCNqqOYid2+xDEolgUWGh81BKdxxaheFeqU24qb+R+aplLs+rfeTFPSIzrlGvN7UJz2nsUcRMikKYIiqZomp++c079xkSv7cVP2yajihNur/phHETLJ/VAQ6xLsCFdF2S350T1Vf0h/ZXn2qT6/R9j1ymJ7gVrOiXAqL21UxWXX85rjkRawejrKdwCXfaZbXoLXJQyGzausRf
 qGcrHRxc
 zLp7RK1lAFABOzDjnPgZzW0p07n0iidaQKFUtJ02E2Nuu6gOFVXidig1zUnkGPPCcjCALxI96BF1jKQ0l/ggiKMOEJ8T8SXY8epijG6lO0O5RdNeGh58O0aW6JzUep4zu4mSDwQGJE8uv3yFr6UT/CmxH0zfgOK68IfiendfgvxJ/cdYZ1zrZnNbmvIX85BlxJZTALTCAFfP8DTImI7fprPhyhqrc4nsKC9hNXHqWPlxdxqhL8RwPOt6nxReigolsXAIbRb7HZRWn5sMUjOVo4fwH5EASzD9AfghIAEqV9y9R0aAuLGfT5kiaCts672zO1WXLxlxV5Iv9eGbxZtNyT7yvYvSvWtE7hK+GazX5XtR0Ws+zOCgIBiaiNsG/P1Q0+kGxgTrau7mjSTg2SW6j/J8DgC4g1XmfOh6ZrWtA52ob5HzOztZn9aXwMOiW8vm9DOdC5/eade57/+OcGNGk8voPpEEyM1ip6fOsKmi/7B2hT9sOAJ+eBFn/XwJfWA20r4WhBmcIoycqBIUJ7iDWfz0h/+mlL4duZWbEi8289vRxrdnZve5D7Xz3vvRAyXjQdRlP7ZB/bQKaWntzwSq3LQMk8uE5jjtdPoOsHDjo/m/SFe8weDr6eeH/YN1DiOojmHWOI/xPSiqY/QQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 9:41=E2=80=AFPM Herbert Xu <herbert@gondor.apana.or=
g.au> wrote:
>
> On Wed, Nov 25, 2026 at 11:08:20AM -0800, Kanchana P. Sridhar wrote:
> >
> > -       if (unlikely(req->unit_size && req->slen > req->unit_size))
> > +       if (unlikely(req->unit_size && acomp_request_dst_isvirt(req)))
> > +               return -EINVAL;
>
> This looks good.

Thanks!

>
> > +       if (unlikely(req->unit_size &&
> > +                       ((comp && req->slen > req->unit_size) ||
> > +                        (!comp && req->dlen > req->unit_size))))
>
> For decompression, shouldn't it just fail unconditionally since
> we do not support batching for it?

Sure. I can modify the decompression check accordingly.

>
> Also how about moving these API guards into the top-level compression
> and decompression functions instead of in the shared path.

That is a good question. I think it is a matter of balancing between
code complexity of the top-level compress/decompress API, and
encapsulating some of that complexity in acomp_do_req_chain(). Would
it be Ok to address this after the patch-series is merged?

Thanks,
Kanchana


>
> Thanks,
> --
> Email: Herbert Xu <herbert@gondor.apana.org.au>
> Home Page: http://gondor.apana.org.au/~herbert/
> PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

