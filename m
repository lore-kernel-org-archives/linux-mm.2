Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 29395606A321
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 05:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=T7CuKnYP
Received: by kanga.kvack.org (Postfix)
	id E62E16B05B4; Sun,  6 Dec 2026 00:27:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E3A816B05B5; Sun,  6 Dec 2026 00:27:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D28B36B05B6; Sun,  6 Dec 2026 00:27:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5AE2C6B05B4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 00:27:28 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C838E80744
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:27:27 +0000 (UTC)
X-FDA: 85512425334.19.2B0B57F
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	by imf14.hostedemail.com (Postfix) with ESMTP id DD270100005
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 05:27:25 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=T7CuKnYP;
	spf=pass (imf14.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.52 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796534846;
	b=nIbOUtBnJbBn1GgHHbgWsBH4fiLnN74LatW5k5A2EvC35mTESj4p91mGC90MSSStcS3FP6
	bEIC0lBH+0O2lFKnAMEvHcN8zDY1EDwFDEugxHEOmqTmg7XWIJcbNl1ArTrF4alasF1Uih
	E0HkoE2xoNShdY02UaUgqTKkAzgK0BQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796534846;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=x9X+s3rKDoaQnmN/18PHLg0hUOFRjbFC+4mWX4inTwk=;
	b=DcuTMHwAtKiT+ctqLJcQBu/1WOeAWAvepxXvdUgKo092bP4pZNhx3PZ9lbzTCV6IMgP2eB
	zI8q6JOV77f/a2VR5dLMUZQhoJvAQdwjNni2xkYqxzdfnkCzTFI4q806X/AHGbqU8G6zKg
	ZbCPq12UqQlvbgWFNwnyVewxNGdrWDo=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=T7CuKnYP;
	spf=pass (imf14.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.52 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2611264c88.0
        for <linux-mm@kvack.org>; Sat, 05 Dec 2026 21:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796534845; x=1797139645; darn=kvack.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x9X+s3rKDoaQnmN/18PHLg0hUOFRjbFC+4mWX4inTwk=;
        b=T7CuKnYPljohBVeXDrHULsLAJBqcBtTMsNQ22A8tdT3SpxWymvRLWlAkKrNWd+hGSW
         j1HPKXoq1C8rAmh+EXivJqxcvZWgNL4DNbnpdrSXjM4btSUaggUSSvxYL0RL3sqd2RG6
         7lY2TGXF8jjJP1/N3m8iLQpMZICUDPFrZ4uCI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534845; x=1797139645;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=x9X+s3rKDoaQnmN/18PHLg0hUOFRjbFC+4mWX4inTwk=;
        b=q5XQI2h7dbN3mWz4DIu8VK1JrGW2o9NINDqjOG5lm/8p3dCG1ApaUcqfsuU+0hciM7
         SCz0n/+QfljJ9+GalQ52LEJXMvYV2OSwPWGfJHFYI5EnweWBs46vdAzeh+uNeel1Yts2
         7VCec8dybaSsqG16QV12vScOKDnhGPtRpVcIxOnCDDy7suPRgF6kOijqYmf94qAL6X2Z
         hCerx7tF2J9iWK1WS5h1XD79v+2FFT2/RI2quYWzi7qMdhAW2BYQzTpiVcPEiwu8PCoP
         nqxMSpVVUNorFMftilh3ryrNQwxcYYIC2EbROlvZY+Sv2Is+k6bb3AXknF0np9QRz3lf
         QQZw==
X-Forwarded-Encrypted: i=1; AL+hErEdHArNXfd+JJfGIyd7kR5uvTKp1SuPv6hKF28e3n3rFq1MtPDAzG6suNFqTtz9WGzN15Sy/n+/Qg==@kvack.org
X-Gm-Message-State: APuU4Z8gP5LA2wI2GVtLAwb2GomqG6oUPh8KSUraAS7OUy6iyuC6WW1/
	j/xrRrqMJO4noN5qcIgM9A05ElICNef+BrJb/RAIUY5AujnLg1Zalk0k2x2HQhCI4w==
X-Gm-Gg: AZFdTZdBVV7ixLNnKvJlCQktOYtyYaci5RNM5emjUP9eWK3PPOqldc+0MNMdvFYPwbw
	Yy9iuOdyNYFPtZWtxt0c+JamN0NOripeHEfTkTn/zagqG9tGCJIBVYqbmL8DbudRCYZYG1toDXA
	xDjYWZYA+rLiTcwDKDaf6rgbYqJVIOl0hkc6OWw6j+aMmKE6XWJmzhdNA69FiXKYVJyFbx+klgr
	Vuy6+4MUhKhXMHbO9NUwcTNf9W2PCZI3sinYUrghZDXkybnxP1pB778nap09vjAGxx0fbix5Lc8
	InTWrTvsAbJ2Bh8GXvt/pF1nDxy4zS5a4l/0ndOo8qvt9noG8wVc4p8Zsqe+Bls9Bd8//OpUHdI
	w/+S9+CeQhEAR83M+NmcZoGvTclZAdKK4b8lyI2OeNTj04ZSqo2QGXETF4SPOwDQFZXrHITKsT7
	q0zk4jSyuQblfmSWt4BNcM0rZbV/zxKxdLfyobWzc1EaCxT8ut1X9+75SpPqdJBIvXM563KB2qE
	OLepXJzxb5VxpuhHolNSJI/vhY3uxN4BCocQIWLjfOZ4fb3hiShXO4Z8tdLP44F7zFBQQmXDmJf
	iUeCCv47BV+au9vpT0bn0OQ+6dQyNx887GXfyL6xMpzuOw6u3dlAa6xBlZAI1CiWzyn5
X-Received: by 2002:a05:701b:260c:b0:192:74cf:1db2 with SMTP id a92af1059eb24-1b5d70ccb6fmr6115356c88.11.1796534844618;
        Sat, 05 Dec 2026 21:27:24 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm23822229eec.16.2026.12.05.21.27.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:27:24 -0800 (PST)
Date: Sun, 6 Dec 2026 14:27:19 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Hongfeng Chen <chenhongfeng0212@gmail.com>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Yosry Ahmed <yosry@kernel.org>, Brian Geffon <bgeffon@google.com>, Jens Axboe <axboe@kernel.dk>, 
	linux-mm@kvack.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Message-ID: <axTxmTgrBiVDMW0x@google.com>
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
 <20261204035642.582133-1-chenhongfeng0212@gmail.com>
 <axTcYGKlBli05jpe@google.com>
 <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4xHMgozbKKShorVBjeh2G+iTjOW1eQskkH2QuvsaCS6-g@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: DD270100005
X-Rspamd-Server: rspam03
X-Stat-Signature: s8fhmt9168sa6gfztmew8e8kq6r9hwc9
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796534845-739931
X-HE-Meta: U2FsdGVkX1/J1282w2CL9ZULjxitTfD2ErRhU5AhSVWh7oQaia9J81g5LyyXe7iXhQUZg1Ytb188+II1z1LkovDlKU6+DHZE+WU9Y2FQyfWGKOgIKZ/8cYthcAshL6QoVfm3aKbeQ//Pt0vn6cO3cLUn+M6y239w3R0o/4Tilly6yjY2UFXD9grEiu5WmYB/EiGiAjM6G6lkq5cGjY5xsXz6LB3k2HvIP2pOjwONlz+R+rct1fPDrDJHgFySrv5lTGgxAhz+Was95PWTh5O11OqFwjDTs7LlO5zbJJbsxC91lk6Arvcb0LwJmulrgeZonSLeEWOjRwqX+TNXHUldXln9R6YA1Kvrbjxrn9Vg29E7TwpZRkB5lA9dIYgJ5drb0aFt5BfawUa5sF76++cPwvnQKjcRYZ1jm5M0cevHFND8quQ/UKti1cbbTkjeU20OBqS/9VHojMFyTkOutbD/dyREIsjVsW4+ayifG+6bzWL2/CPSVx7YuD5Pr0grsUiTwfkJ648jVSi4OOLbY81911ucWD0imJb+MJAnAoUKnDeWhyDXF2v9rbhm2IMnsN/P3yYi/UaT8QRC+zfrpI9MHzo5ad5Dv/CUmkRWMdTP4m2ctQF2lyXYCF7wAbbXj5wwa4OtFChCDj7qEuYLeUIk0TMhEOY/CSi+eR32XLyCXAV5Pl7zDe+3UAmxLtV6nKsOHq4KoAFjDhl2ZJSLdv7Nl3XRu/Fnw5XhnMaQb2ixA/99JfGqCgqbwJiBgxLhSyhb5ckHzVQXn6cleD55Rbz0o1RGcxUQrqLjGVceYi3EnKSKUfh8I4TVDjvxJ21XgSL8a2OUf3dvBNbhomy1MoK4MY872TJhCjA+qmIzX+fMgbAUY+RpWcbzNkLZCR+VvNdsL7AfrXO7KegxOUUwPh1eEZ+kEigMk/3ByZTSh/tae79thHCAL4q8wu4nvjT/gmxYreAn95VeO2YKO4m41eC
 Qj07CM41
 OCjTABlW/27/g8y1QBlwZHFjaxwotXxVAm4afZ425+zX/moI4DMka/Ewj75aDom3FMaYVhBibzmdlOVo3cDhG8GFiaJAEDYNqSQ7jCf7mK5RSK7M5QEWUSH4fIFfvBQsKrHqyzRPiri+sMvKNb0v/Tiz23mneW8vZkLSq94mFsEl5jFS9Z3o1rlgJ5t9mGftDyIsYGp73WPo1fSNkMbw+SxpVKw+usqgUQIK7fsVhxM0hin5Tzg++DPgz5R5fSJCxHLOZXPzpsL9qDVHrV1wiwGPHiBrqlbW6Vp2/Y8Li783mU+K4OqPQhHsoMCOrFOibFGg+jE+6pyt8p57AkYK88g7p3qWCXMcaD0ulvuLN5hv72kIRaC/4/7Bh7J+beEUjRhwzr7GEl21vx/tGf5vO4fg1GSw7A6ekz+FBfUxl562KGzVaZsaR/H6vqwPLOtUq4BZBXHOWI800R1WtXMbfcZSDb0nE6SYNTsn2XPF4kX/rmdAd/UjgkgVCZY6JYfjR+6eUEigmGoG+Jiu70mB2xz/wvloCINzyYy/3BhfQrk68R/DRNf6jwho5x3NhKV5BmMkMTIPnpeHJoQTLEfZGYlGaEw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/06 12:58), Barry Song wrote:
> On Sun, Dec 6, 2026 at 11:55 AM Sergey Senozhatsky
> <senozhatsky@chromium.org> wrote:
> >
> > On (26/12/04 11:56), Hongfeng Chen wrote:
> > [..]
> > > @@ -106,7 +106,7 @@ static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
> > >  {
> > >       struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
> > >
> > > -     local64_add(amount, &stats->stat[item]);
> > > +     WRITE_ONCE(stats->stat[item], stats->stat[item] + amount);
> > >       put_cpu_ptr(zram->pcpu_stats);
> > >  }
> > >
> > > @@ -115,7 +115,7 @@ static void zram_stat_sub(struct zram *zram, enum zram_pcpu_stat item,
> > >  {
> > >       struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
> > >
> > > -     local64_sub(amount, &stats->stat[item]);
> > > +     WRITE_ONCE(stats->stat[item], stats->stat[item] - amount);
> > >       put_cpu_ptr(zram->pcpu_stats);
> >
> > How about __local64_add() / __local64_sub()?
> 
> Makes sense to me, thanks!

It seems that on arm64 with LTO enabled __READ_ONCE emits ldapr/ldar +
"memory".  So I ended up doing s64, with u64_stats_sync, basically
what Hongfeng had in RFC patch.

