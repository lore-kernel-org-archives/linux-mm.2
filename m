Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0D40606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 11:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/Q2eQFB
Received: by kanga.kvack.org (Postfix)
	id F23856B06D1; Fri, 11 Dec 2026 06:34:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EFBF56B06D3; Fri, 11 Dec 2026 06:34:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E12276B06D4; Fri, 11 Dec 2026 06:34:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 759206B06D1
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:34:57 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 042301C43AD
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:34:56 +0000 (UTC)
X-FDA: 85531495434.15.9C2E91D
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	by imf02.hostedemail.com (Postfix) with ESMTP id 1AFAF80011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:34:54 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="s/Q2eQFB";
	spf=pass (imf02.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.224.43 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796988895;
	b=suLDK+4G8sowwK6YE6R9k2KirwuCwCue6FMavdJESbUeby8X2PV8i2YeGG8RXnoBymlp/k
	Rb2t2LGdxWnPwnqP6A7KYt/AJ5/pwIHgzj9aZkLEzuogs9eosH3Z23G6io5yG1nXsLtOA2
	lUhoGDUz00OrVVcDl+bla/Lc7Dovr5M=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796988895;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dLZl7FHX+JL7k/LXI4XKbYIfdSVhIXQitURhEKPOfy0=;
	b=Mlno9pqgITwAalgAPXEmrI9qc+DhERGLostMkLMG0VyzSDe6m57YQLmRvXJKbTKdTYw3G6
	U5Ts5PqfAxw5mqmj0M/R9JjkDzoUJ/cuvt8OEFRoxryJpq0fdM5itUkNvImXd2nRDDAjzb
	C7fWpAkXkkirTyh5prc8dXfKE1KOr3o=
ARC-Authentication-Results: i=2;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="s/Q2eQFB";
	spf=pass (imf02.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.224.43 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso779434d50.2
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 03:34:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796988894; cv=none;
        d=google.com; s=arc-20260327;
        b=bGnLdKtt6A8MSwzbqQbLcx/pTYPH8LUhqAy2Skyso1eXh2cGmKIgse1ROf94MyE+pj
         icIiTl4hAsmtccnhbmHIgs9S7H9K8sGWslrBRZAkNmSKsqMmC2QQbU0lMI8R20kfFHU7
         SYE/YRUb9zG7UAvyWTo616PVM4EBtbFiSPzC4nVSYqf1UgOHUGguaAHKy+52SjX4YT//
         ADkFmfGoX6C2KTpllz/IPlMfaStFa3UYYTGmTyyjGfS0IzlS90nn3+fuLuNyfEg+66iE
         bCj+pT1qpFCFMnJNsVx7NUjGXtA7n/RZHGvq+kwPGchOfWltanNCEG5EGk9+1XyKxvZP
         vzLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dLZl7FHX+JL7k/LXI4XKbYIfdSVhIXQitURhEKPOfy0=;
        fh=N72wFI9KAOHznagQSg/PCt7xj7Y18EaQmdGqA+JG+0w=;
        b=m+7EYS398UQG+05lB7hvh1LSI6OkqnQ70ub0zh/is4TF+jyPF5yvY2F0O9Uwo6JJkB
         2kareOhz8xFR8ZYdcDyaJ2CVhZW7VMqBbeLzMUwDy3DlomQR7KTU7FXpGuvWDo4J9VAh
         DnhpH64GIpSMg0lqGTRq0FChpCdH2rcM2tW/n5xjELyFe67IqHZvUtBadj+rxEMYmn3z
         M4exh/Cl5usV+msO6jOeBV10u1GJD7PYIH9loAcHzPOKgrkkpo6Zvo4Qrj8vVS5z63EI
         s7dpuTdBpzcH22DjmdmVSNakkCvR7wkV/YrxUdQhEwUgM71PMCdt9lbBhvlPl7sZx84K
         OAHg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796988894; x=1797593694; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dLZl7FHX+JL7k/LXI4XKbYIfdSVhIXQitURhEKPOfy0=;
        b=s/Q2eQFBxg8OoydBlg8nWBWlZ3Geg4Wf6BTu6CdKcLBnBHKm8nLCcJnvGnmZ2wVFUj
         VrHUeSZH+/YCTjTpmQZRzoXYAtSN8Fw6NsV/oMn3JG33R9fXqLjwRlLBqjo5yBvTqbiI
         Z2kxHbS1OENsGegcCHLOiQSC4Voxud7sIO0+qATFK1QMWs/tJu9V7+RCYKKyfn3VYvxQ
         mB/7jijQtev46TIkE+q3QfJ5GuiIWdj4rK0+M45ivTNbNjbM/P69Szc6VOakMPxw7itt
         vyemSTgP3WOe5r+7gQOf3Mu4PA3A/BXrUMMJcAZTpLyj94wFo8qBAUs2Ey4AmU70LUpK
         6asw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988894; x=1797593694;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dLZl7FHX+JL7k/LXI4XKbYIfdSVhIXQitURhEKPOfy0=;
        b=mwYyYbvJE0wWWgaoty6IPhB5RDyiWoJ4ngKW1wheocEuQcHnZr48fX6YohCTK70nQW
         v8T2Ccs4SZ0B3uKNaGQZlCzOGZZfFaoAP2YC4xDviP0p9DQktEac/EwcnBB9PQ8sQXpZ
         ypqJerXvTzNP287D7JGkUE89R21d6J0+lod2Y8AMjdhPaZE0M9ZLSBf6vxhGsRlCjtFk
         EMWi9HH0MIh9a2rhGEHA4aV9DjEjRQ1sZur00O6UTSCIeqOxGs1yHe4ohP+25s+0ghnP
         j+tlAmj7WryljWaac4IVCX9wCEoWWjkTEL1xuoN5E5R45DSBy7nnuTMRXxMv9FXoo1Jn
         dPmw==
X-Forwarded-Encrypted: i=1; AL+hErGU2A+f0otaoL2gS6IPMo3CYI2vDwlYja8fpsO/WLz6mXUfFPtV60AtbUqVHHcgp1Zw55b8tF56Gg==@kvack.org
X-Gm-Message-State: AB4q+uEHavqZ+vHoIuTUrS02jV223tqJqqfwloTL8OpqJIMq3CB9yBc1
	mdsI+l2maOxzI639pRJCkxzdmcY5I7D6hd+FR1D6BoLyTEYcy9SB/5eIMpATrUGhX1o4lVeE3YT
	7Cbs2L1jDXvVcP187E/cmjVBp6nhozZc=
X-Gm-Gg: AZFdTZcKLyVy7sPxD6sDnLgK4cDmWVB+pmEZt23lwtwwqAJ3kapt6KpD3H7byEs6GUf
	XNPWOvkI9LvYKKHq28dStISjDP+0M0+XPuWllMqrrASkxEehZSyH+lf2xC1/HIuCIcKsdbKUqdG
	gX9yHukPoPbpjOvkLz7UtTkQ6+9reeYBZQ1VihOPlpEpydRwVoVMCqDuW6l9fkLzaHKMkRZr5G7
	1/+fJDBfk+7qT4gt8KkEa/s1n7hE5bdpYjaypEI7x+xFy1AP3bYKliSirCVBdLXoR6A7YI7XZO2
	VXe0Gfm1JEJ8gYoJkphGgz7oYBc3g59T/UpIeJnHcB7voEI26iU/SS/Z2+b8XgtdtO3k3VvdLqH
	Gd6mp1eLeKEtnrBtdtscAi+JrQcbLw8Yu06x/NRWTFO7kygOB8fMeOJUNu6FEroFfmqAqZ6mN3g
	fY/phArtp8zcKjcyTRoM4Gyb1zO1pA93HWCKrIHgtwT0+1nvQ=
X-Received: by 2002:a05:690e:12cb:b0:67d:b2e3:e584 with SMTP id
 956f58d0204a3-680501053e9mr1205191d50.90.1796988894200; Fri, 11 Dec 2026
 03:34:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
 <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com>
 <sashiko-outbox-259224@kernel.org> <CABFDxMEYr7P9-X719qrSr00yd==SwhsX3Sp90q1NhJEV4RKRWQ@mail.gmail.com>
 <axvcXeRfd-nc5L5U@minisforum>
In-Reply-To: <axvcXeRfd-nc5L5U@minisforum>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Fri, 11 Dec 2026 20:34:42 +0900
X-Gm-Features: Aa3M54rOJoRYe3Q1aliWY_Lzjne41YIU_vtDLKsib4vkKTDeqKlcKXolc2r-yew
Message-ID: <CABFDxMHfzBhYVDBv5gtoMaN-EjN5qVNm7aoMoX=iTj8uXo0F7Q@mail.gmail.com>
Subject: Re: [PATCH RESEND v2 3/4] mm/slub: copy only the requested size in kvrealloc()
To: Harry Yoo <harry@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, 
	David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: mnyfi1koin6t7tu3b9obkdyk58awzstk
X-Rspam-User:
X-Rspamd-Queue-Id: 1AFAF80011
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796988894-123650
X-HE-Meta: U2FsdGVkX18F+cheah0xnusckLKjLO6DojvsvbPBy0nj8UXzIKsCTrwdkPbLaCcl6kzcUceJKASJjYCcfhbQXW3QUCc0fqsV5QDikr2D8EsplVy5MCNL6KeEjHP5rPLh7W4F9fs53y0XVfD1jjub2hxC3nHDt4E+SIe2scjdbLJYDC2m8YP7BXQdZ12OgvV9TQtFnRdBFNGGsRz8Ful+JFwDMhEoKWzUi2VCRWzQjeNZuvCQwf7XPalF/w6YRbLasd1cBA3wDeftA5ije1wV0vhm+3R53PROWZUStSIGzEEyYyYkWMnnCKjLFtuTsV33HGAnE5g1u/zWdE4hquSrNi7V5qqaLY6yW1G/Cjv08/TCxxi15V87Hl4IXZzoO9M7reEYtV7VrwcC7rGgEJ7dcL39ZBShhlPMpPg5GtDhm8kTYpPlTltB8/jgu2EM4/TxibDTkV9JZMZKi/r/ivbz3XDxk8ynU5R97WXtimSQjD2MnsexrIbGr7XBnO7E41S5quG3nLlyKny5+89Ol3WJTaI88yMkW/qtNgapsfmseINcmGPXMvq5E/PDr72D06q6pnLuhabqjsMJsef8ELmbaBG7Tc2JwPBKMZ5hnqeUxzhwZq0yiLsLG4sYNJW+rsQQ1v6aymGIGzY2zlNrFxJSqbXG3nGSRAZBpN3MNdbyTOztLJtnfknWW8OAMAzDVJql1YkCd2DzjYWnlMcCEas9hfTuNl4qKQexKuq/d8QBRJtBCTur7Gkr+nhcfi6etLpCzpoVhr7Df2Z9LSefB9KwyBfEdiRtnBY7/8pKf2vpbOJHV9oA/nNU4qvz9gcFnJjbHQxZ51iAE5i2RFmLhYe6784M7EHafovAAJi7nI/KaHZKIq+DPqoXa0ree4TUPJeu6HCV7Ed/AOMz0Hc1u+ASB8CsGUlbzN9g0Abu9UKuu20PNAR6Wwxvd+xcokWBiZ0O8lqeYMNMsGuCqiMEGoG
 IImJVsfC
 416BmVbY893pRRGlskP1l2o/zbYIZe24Cd56k0JXVEUpraza/rXFL8Xu2XpjbLiuedw+R/+cUnOdpZyfxUfbJNTY8OCGcJHGzASxTvOH/6YXqvg7cRGCQiB0JlMnDxKyMJ4PffRFWgqJGWpJ6Z0qjWxrQ+rYMa4z/4XEAD9jNFcn7psPWNnRrW7GXUydbN97auxad2czXBYAXWKwoqPE2RCuJsFFPx1gnY5vYOI2+shTiF1BCoiTNJVhMnZmPlHSK8A7jfuDaaFxXtVigxBpbMiyTwfSGezDM0uJhZpGuXEgeLpJSDk5usoWc/06BN7fSCu32ym7G+OLQnpIKzCG+pu2g7bHQJsfNdJHcOd6dGlh+p4wyprTAuKeWFOHdQW+lCBhUBfe2+Gv+OXl4uov8x1mdwcJG+/1cgF6pCBp8nbf/OZc/SpelenuM6FbDe4+88+AHyIlXEz8oLTGmgVYjrq8j3/vPfvgAPj8//yfvDO/yjPW9QSEePR8NFzp0kJyCJP7NLg3bc5RPTqGBhqtqcc1qzsNtwlGPVb+bG2UQUqyHDtn0iShQxp62VSn3Ew1uNKsmtCLoHTe/de+2cCv+BrYEoQenEt/GWVRXr6BYzFlSNa+Sa1SjN1XyXEQQvrOFCwWXDX85E1F7CwhZparJJ2ZC4OP/Kg9Ba69/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

2026=EB=85=84 12=EC=9B=94 11=EC=9D=BC (=EA=B8=88) =EC=98=A4=ED=9B=84 8:24, =
Harry Yoo <harry@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On Thu, Dec 10, 2026 at 03:20:12AM +0900, Sang-Heon Jeon wrote:
> > 2026=EB=85=84 12=EC=9B=94 10=EC=9D=BC (=EB=AA=A9) =EC=98=A4=EC=A0=84 2:=
02, <sashiko-bot@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
> > >
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue to consider:
> > > - [Medium] mm/slub: kvrealloc_node_align_noprof() drops
> > >   kasan_check_byte() guard
> > > --
> > >
> > > commit 5f50febd27e53311ec4acf4542f11bb33db7b899
> > > Author: Sang-Heon Jeon <ekffu200098@gmail.com>
> > >
> > > mm/slub: copy only the requested size in kvrealloc()
> > >
> > > This commit factors out realloc_orig_size() from __do_krealloc() and
> > > uses it in kvrealloc_node_align_noprof() so the fallback path copies
> > > only the requested size rather than ksize(p).
> > >
> > > > diff --git a/mm/slub.c b/mm/slub.c
> > > > index 8e6e900fc39ba..187d43372d0c8 100644
> > > > --- a/mm/slub.c
> > > > +++ b/mm/slub.c
> > >
> > > [ ... ]
> > >
> > > > @@ -7272,10 +7284,10 @@ void *kvrealloc_node_align_noprof(const voi=
d *p, DECL_TOKEN_PARAMS(size, token),
> > > >               if (!n)
> > > >                       return NULL;
> > > >
> > > > -             if (p) {
> > > > +             if (!ZERO_OR_NULL_PTR(p)) {
> > > >                       /* We already know that `p` is not a vmalloc =
address. */
> > > >                       kasan_disable_current();
> > > > -                     memcpy(n, kasan_reset_tag(p), min(size, ksize=
(p)));
> > > > +                     memcpy(n, kasan_reset_tag(p), min(size, reall=
oc_orig_size(p, NULL)));
> > > >                       kasan_enable_current();
> > > >
> > > >                       kfree(p);
> > >
> > > [Severity: Medium]
> > > Does replacing ksize(p) with realloc_orig_size(p, NULL) drop the
> > > kasan_check_byte(p) guard on this fallback path?
> > >
> > > When a caller passes a freed or invalid non-vmalloc pointer,
> > > __do_krealloc() rejects it via !kasan_check_byte(p) and returns NULL.
> > > kvrealloc_node_align_noprof() treats that as an allocation failure an=
d
> > > falls back to __kvmalloc_node_noprof(), which can reach this memcpy()=
.
> >
> > Right. I'd prefer kvrealloc() to return NULL in that case.
> > 26a5ca7a73be ("kasan, mm: fail krealloc on freed objects") explains
> > why krealloc() returns NULL, and I don't see why kvrealloc() behaves
> > differently. If so, should I make that change into a separate patch?
>
> Yes as a separate patch please.
> The change itself makes sense, but not as part of the fix.
>
> As I replied elsewhere I'll take v1 of this.
>
> Let's separate 'factoring out duplicated code' part into a follow-up
> as well.

Sure, I'll wait for v1 to land in 7.5-rc1 and work on top of it.

> --
> Cheers,
> Harry / Hyeonggon

Best regards,
Sang-Heon Jeon

