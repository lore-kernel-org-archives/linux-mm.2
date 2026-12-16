Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B9130606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 11:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PNi2VYm4
Received: by kanga.kvack.org (Postfix)
	id C67FC6B00EF; Wed, 16 Dec 2026 06:08:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C3F976B05B6; Wed, 16 Dec 2026 06:08:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B2DEC6B05B7; Wed, 16 Dec 2026 06:08:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 78D246B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:08:17 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CD95BC0F33
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:08:14 +0000 (UTC)
X-FDA: 85549572108.11.D1CD837
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	by imf08.hostedemail.com (Postfix) with ESMTP id C6E0916000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:08:12 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=PNi2VYm4;
	spf=none (imf08.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.48) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797419293;
	b=jY/Pfj/ls6JA53K1anbUwK8jacJnDMG4BnzWU0T1GDa95cv6QhzXsyrZW4VbinhespRB3J
	W8n7JlE3383cwyrUf8VeCBqw7/ryuhP+6UFsBfn68KqR87p6CvI331BuV9g2kLpI3R2hCc
	Y4JCeEYMKYJFIU3iJw1/bKa7VvzTfd8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797419293;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZvO4+6cfayLljQRTQuVnfVcMenquI9K5jr3dLX/2y/o=;
	b=ecFcbU757tTderOm4WFdje2gTWld2VQ3TV0xkcOT4m1dW8/As3iLqHCoe2pOredbUOtp+X
	zsD4DN04u8Yf77dRQuYOkzE1oakCiXS1d00FTJyyk904M5JKV1nlmih/iFbKWRu7Baqn5S
	qXXwfwGyuIKEE4uPiN/w68q5p1eoCT0=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.s=20260707 header.b=PNi2VYm4;
	spf=none (imf08.hostedemail.com: domain of matt@readmodwrite.com has no SPF policy when checking 209.85.221.48) smtp.mailfrom=matt@readmodwrite.com;
	dmarc=none
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so1138229f8f.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797419291; x=1798024091; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZvO4+6cfayLljQRTQuVnfVcMenquI9K5jr3dLX/2y/o=;
        b=PNi2VYm40i/h4mTpSTwUUjGxIVVU0XgcbXVbG1/amjmrQM0RXQtLYS8eAL9I6ah3JK
         SiTuI4NXQI7uU9m4DAebMYOZg2LDa7IkYPFPUbloy55HdE8dKSeuVYZeKuFpbPjKqWBI
         D6hQymmwbgUF4R2Rf4YzWZlQ+H3jmCuvkkHUWeq3q0gz9RzZexoBLGSrVSVRQJIesCIt
         y8L3LXHja9Lm1WM6zun1AusIQKGFGl8BuqZ0qF1fsbnOwaeD7vrBsEQEX6rdUSaGgnol
         xjIOE8P7eFbelLXxNfsDQ+ZyrtZtf5vTGo1qFZoRKvBf/cIfhgjB3SmAymIQdUVXisxq
         /KwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419291; x=1798024091;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZvO4+6cfayLljQRTQuVnfVcMenquI9K5jr3dLX/2y/o=;
        b=lAbbEOAIBQ7QWwgGsvZD6xgJAW9jgZ7GLLNr4GW6at08c/W52zGoTHCm3wTolPm6+9
         tMyXqLoW2xR+urplHy1xJ39sOZhgF9Dms+sgYwv+inneVJ7n8Tblfe6bp1zthWd23F8V
         lmNrKhhZ7s5YRCmwSu1XEmFKr4g+yK28UC+p3FNhFWA9q2OGZQT7Mzpw0aNyW7vqAPnp
         FWH9iqpbo17a4i+w7Ut55UhXwQ3p98G9HnIFxfAc6HoLTzswFeHb259YR3tdfSp2sdZf
         9Q7G0f3yLuSxxM6rMk8wd8KcEQURimalEjPxB3p0lznsMx9rF5qaJYrBpNKIRg8w+RoM
         da1w==
X-Forwarded-Encrypted: i=1; AL+hErHLo5tyO5qg/718iZVPvXhmogG9gqGPL6tYzGKQKZNEumztJtd8Pcaspkgz9LYJiHkHm04f4ybVbA==@kvack.org
X-Gm-Message-State: AB4q+uH92qOpo9ENK/Tb9WpP2F4G1F+6JhfgwCMc5h/5viJUa8yj5c0s
	tTkgXUpKzautLOtcq0Wa+PzawgEkXRqnhksCT+YD218Yh1D0QbqU6zQJ4D1WjKhiuKI=
X-Gm-Gg: AZFdTZdDd5R0sk07IRxJCVxpKcd6f0SeLuWvBeTbU5QJ7Ac1+wolr62qwd+H+0JnQtF
	kdV2HPXK/r2mbxYtGJNQUwXjq/a382VO4sjX0ukggjTSPp2Aw5NkLF98xkAR9jT8DY+Mn46goHi
	nCwskAx3IjrHwMOXEYUun45iPTJ4O4K8MPsAa/HEjt7WhrSETeah4sQPHpxmOdhbzNQIABJ/CRb
	Yt5JTkB1vFbxSM2iBqHWCUSvfrVzsYSHVEbswHohrnhJ/i6uP7nHEtUpDFMcBeHnF96U+eaAfTy
	WI7lcLVV/VR24beCzw/eCiqdsi7iSBG34sl58atiP+Ad2it750LP+vzBqRtZBIIUvWnfJZez7Hl
	NjKH9+D0UfNskYYsIHp8RAZLzeRsbl1CycPeiBWzXUpftbQd+YcK3NFJgYjoiFkdcdxeorgsyMm
	Mg3pjnjMy2WVeHYUk7T2c9kdOe7mYsyt3M/4L2EKd7ofHBxB+vONCsbeaDcgpxvuJrSCTCP4LmY
	nma9n6MY6diZtAaoskJ3hpQnpWZO6KrEizzh7/8y8vv3YMo/YHwPHmsFfR+wPSz1kO2wCTjFVc5
	Zlhribhe2mr6+hGXuChAzT/AD2KrJWXsEInK
X-Received: by 2002:a05:600c:310e:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bd936bf32dmr35605375e9.9.1797419290669;
        Wed, 16 Dec 2026 03:08:10 -0800 (PST)
Received: from localhost ([2a09:bac6:37aa:ebe::178:1e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93490ebdsm33024565e9.3.2026.12.16.03.08.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:08:09 -0800 (PST)
Date: Wed, 16 Dec 2026 11:08:08 +0000
From: Matt Fleming <matt@readmodwrite.com>
To: Alexander Potapenko <glider@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Marco Elver <elver@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Oscar Salvador <osalvador@suse.de>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Jani Nikula <jani.nikula@intel.com>, 
	Jan Kiszka <jan.kiszka@siemens.com>, Kieran Bingham <kbingham@kernel.org>, 
	Omar Sandoval <osandov@osandov.com>, Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, 
	kernel-team@cloudflare.com
Subject: Re: [PATCH v5 02/10] stackdepot: add caller-owned stack trace
 fetching
Message-ID: <ayJxCUl3hOEgndnl@mfleming-Dell-Pro-Max-14-Premium-MA14250>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-3-matt@readmodwrite.com>
 <CAG_fn=U+4jFkDWbr5bcY3vUCR=VetGF+wdFSTd+yvoUNoPxARA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAG_fn=U+4jFkDWbr5bcY3vUCR=VetGF+wdFSTd+yvoUNoPxARA@mail.gmail.com>
X-Stat-Signature: joqnuo3aawe81he7xpaf7f86ng67xx8n
X-Rspam-User:
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C6E0916000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1797419292-627313
X-HE-Meta: U2FsdGVkX1/cKkJC8aUNYDgJR14HtOG0QKt9UimJ/B843jRUmCLrO9lRIIk6l3+xn5jOaqVKSXVgZwYsiJaNR4tD79DtuPRYl1mWKiNtRMoq66rPbEFgFJWn8jmLIKw2Mn3vD9ngrlnHslnaigl/gypaTnZVom4PN8r1eRqY4wamBW8KuiDZ72rrqDqZW8EXPg4pizWY9s+b/hGJ5vUhfbj6LVIDMRTqZDcgcNuYMW+Qk/1TixdkHWsDsJdpsZupHAT3DPwEoKJmKJ4Wbwpug4x19zFFRyogqgVawOx4Jn58xkz2BJtoCseQRzQe1xr4nXiljp3Hh2EFQPrYABOEhaCNeQrW6uMVFOGdYb3O3vwB9Naq1Qh2gPcTllavI7fl6hSVqt8hmrL8bBePAmMvbTd95Dlm88LwK6/CPelY8dD6/VH5ldbQ6msZgdS7RUSQO9IidIbkMlP4qbXauD6UE/YwkhpKoC7u326xSQqM4OJPjeR5vFHi2QojOflN2ar3XQUlyf/fikl7uspmWmQRHL5MQX5VhS3gwe3tNvsdQmYLB5eJ6sQk8dfUOur8xJdiZAqm6D0gYNnbbYsXyIot50CqKKsE9WAMKFbROR0zNMbpYliu0Eb5Cl98SA/jNwhhbpelvaHRMMqP9+l6DPSSTLMf8YQLamV2Q6Gfw4KXdLG/pJ3elOWhMFoG/9SWGg4I/jPJBT33V9CC6g+Qs9I8w0R2jjnCXdnQeiM/rJeLJKq7HuZK9BYKja3euiCUCNZkH/aPQVwZd+wy3i5MEGqB56EKw+V3Oswpo4MpaZvsVasj6bMi6RQ/oOYw8SYeYhcYJZIxFXq+a/c+3HwJ1Da7Rxvpv3ATyIumPROSz1sO4xnmOzE9hj/RT5c+XPNMSTFL2aj8/XVvWz6F1mUDjfhpTlH8w1shHP6QUOGMW0YS62/ca6iBTdMuFiQKX7nf3gzjvDSY93CqXX5ni7Drml/
 Izy3zIr0
 uHFVEvBrPBaYeAoiBlpC+BiDFvRr60dLduisfmqhVrUOJYeUcI22UODT9WZPLqcp6NPTl8ad5EzPjhhVNGCHzRtDNftAP4+VgQcfVeiRDJJXXK6fdjTUL3CdCms1WwXVUXBfRb0Oz4IRt8OPO82UR3/ODec3HRSVetSAZSI7SEKqM9C4YuoPePdbhnN1ximkYpzpOwKz1XKunYv9fZzkIUyYFYMe/6eLJsNTuXMhSr3nG144JykBlLaHCdsLl6XwV9+9zuD4O/DTf2bANG/lyr1oany58YC9rjGSmV/4MS8HJcBUNqUmi0pIgrfMBrTtAauJIiOeLL5q+Nh7a2XbIHyK5m3boJPKHqQZC2RBNWyqlMXn59+MNlZrBScPfAWhFA4FWHC0oIHoXpkM4jREseMzO3ng7iZy9sO8Rp3Ud5sBO46z7xHJ7867A6PYri0a14xV2DmkeI8xVijI+aqhz0xgiFxv0MK+48/ZoF64sA6KzqTwmxxXoIVQ+frlfnXrt5ltb6dOWyT/XYmAnFS4voFdDqxELTQqzrbQ8bQs060Q0sJvRhTu5iB/uSrrnAxM9GtkIRrpYyRKWFHnnNyQt7j8XwuSNCaUhq/QudkT6R0Ted4qxvyE7wPwJ+trAsqqVdiB6r0M57EOypjW4IFwaibdcPKRNAu44rBAG15/8tRGYT4UZYmFo8sGc3d2Zl1mbOuUAAmeYvvFby8x0Se0TbAFLakv41jVufg0wh+3DJYfXQ8yXiy8R0ZEBNFvYC1sp0U4JfmNV2lhFjYhgj4yWhcWSQHfH27guLQYs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 03:34:43PM +0100, Alexander Potapenko wrote:
> On Mon, Dec 7, 2026 at 2:38 PM Matt Fleming <matt@readmodwrite.com> wrote:
> >
> > From: Caleb Kan <ckan@cloudflare.com>
> >
> > stack_depot_fetch() returns a pointer to contiguous storage owned by stack
> > depot. That cannot work once a later patch stores compressed frames, so
> > callers need an interface that copies the trace.
> >
> > Add stack_depot_fetch_into() to copy a complete trace into caller-owned
> > storage. Leave the destination unchanged when it is too small, keep a zero
> > handle as a no-op, and document that callers must keep the handle valid
> > while copying it. Warn and return 0 if a caller passes a NULL buffer, zero
> > capacity or a buffer that is too small for a valid handle.
> >
> > Unpoison the copied entries before returning them because
> > lib/stackdepot.c is not instrumented by KMSAN. Add built-in KUnit tests for
> > exact and oversized destinations and zero handles.
> > Later patches add tests for stack depot internals.
> >
> > Signed-off-by: Caleb Kan <ckan@cloudflare.com>
> > [mfleming: reworded for compressed frames, WARN on undersized buffers]
> > Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
> 
> Reviewed-by: Alexander Potapenko <glider@google.com>
> 
> But Sashiko is right, the tests are worth skipping when stack_depot_disable=on

Right, good point. I'll fix this in v6.

