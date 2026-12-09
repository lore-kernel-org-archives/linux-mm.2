Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D28F606A327
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 20:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QaYdX5MS
Received: by kanga.kvack.org (Postfix)
	id 742796B05B0; Wed,  9 Dec 2026 15:56:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6F3CD6B05B3; Wed,  9 Dec 2026 15:56:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E2E26B05B4; Wed,  9 Dec 2026 15:56:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 245926B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 15:56:57 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 6E472A8097
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:56:56 +0000 (UTC)
X-FDA: 85525654032.16.43582D5
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	by imf23.hostedemail.com (Postfix) with ESMTP id 7607E14000B
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 20:56:54 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QaYdX5MS;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf23.hostedemail.com: domain of jstultz@google.com designates 209.85.221.51 as permitted sender) smtp.mailfrom=jstultz@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796849814;
	b=29uKKNypwl5dIAE1PRPwouu3+ASscbRbcDvPex8vmlP8FSx7harf1HFUKoxpYcNmoOh1k0
	/Han5VrbWlgQWokh5cNXqihlVZMXOkYVBWCgvVeirfx88NOqw4HHU1ENuQg7DuodzWndBX
	zbIw/EzGl/izG/aboir3PgECaeNRuGw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796849814;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
	b=AGTvCldxoSSaZdcIYXaio4MipeS2dwIUObHyOiULMa5rd6wjshd4MGkLqc14meV0KgtC87
	1gJZKsPeIimjqWHM9cmrGXSYTUCnCUF5wIru8++UIXjJk95g0mP1Tdga23I/N6xhEs1eWB
	3fPChVo1ylLXjf7nKa6hG/urXbhyMwM=
ARC-Authentication-Results: i=2;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QaYdX5MS;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf23.hostedemail.com: domain of jstultz@google.com designates 209.85.221.51 as permitted sender) smtp.mailfrom=jstultz@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a9be758734so1128013f8f.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 12:56:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796849813; cv=none;
        d=google.com; s=arc-20260327;
        b=jlBNtgajwtN5QpDNVPP+9oOjZythxcuIy1qH3oLj4lMSbRNQRtOuI9hoAZ0anaon5R
         DGSPAT1KGc+2was0wz9z3VQID499jHktmSNq7Qrw5X0i+9+5qowpT0TyfaFiisqiZYHm
         PFME6Rg7JvgYF2wMUq1eLOE2LPvUlUXMaj3jHj4MH5LOK0OQgXr44WRpW8DpSl92iP2P
         cgZG9d7Ws2sg+SZH4zrjlFWAsxn5rGAlXiRQ7vsUNOwWj/U1MlImpoP/uG6VdMzkJd1B
         pNMrIi8j0mnfoAfBcyHloyIbTfpJEIu7eYEdqQ6surMrFmXg/PYsNioQJHmwYhMZGs4G
         5+Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        fh=Ul1KydtmNtfXON/KsaoNlYqxE1GlmjhAAVHcx/0vflw=;
        b=OVSJgvBDZv/RbuVke39Htg+QCo/VdbS84GjYkq2bAwBW/6jfYlkW4gd1HRFX9OrCra
         i729gqdNXQIAHGHyGecN+h2PnRaPDOp4//ZxzH3L2LyQQn4yLM59ltbVIv+ETvaVx6qb
         MjjxBDJmR7KCSrTUM38G8g+oAlVgRoH+w3x7Be0HgekohP31gBqXPrjhR+ybHzcRCbhz
         PSlnYNACVBurFuSerXPJK3b4PR8g+7ir6LNgokKasjJu3WEyk8S9GUXlHAICiTQFfU37
         l5l5zq6R/Z6OyRoHC/cRIQT5/QYJVtwRiArBMmMYCQwRwTwtBkaIfQUydSmlvkMdqa7F
         AOXw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796849813; x=1797454613; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        b=QaYdX5MSpp/5wki4n4Pn9LJx/L6nLM2PvUp7f1OAgwtx3AdEcUhnixyY/8nvm21tNQ
         XNrIVG8F1zGJbbaZcMOr7nKXt1c/wqamgD/vBkg1x9ri7EgwauerMazFM50bFofD+hbV
         xWJDphV1xzCARRrGgvq8TfNyFG2Gnuo5reaQYZvQq2mHPf2TZ10GpUJ6C95mSpZxz/iA
         QRd1a5yqQ/eZbk77WBABmuu6wcrko9a3/ngj7da2g7QI0QrcSajRvqDDJTN+AY/XT3DL
         OdUjZo9WidqkOXXItDdp/DFqq2i4pbO8VO3WSAv2PyPAtO1TkZMpJQkzcnKkWoYLnDLA
         YANQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849813; x=1797454613;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DGt/ITQCPdg3d9HSMUxNGQOsgxp6+y3vtVr5OT1I56s=;
        b=Fy5OXan5d4KZzTy2KL88xVXNxcyXFhqajfda+OlUaITZfsOlgOMaFGo05yNuVzrTWh
         8abpWhbACCLQtJwV1tYjP3G/RXSETyVm6zJACg6pD4r6gOMs7zknb+7Cx9Y4gnOGWTck
         zPk3mzYONQbH+zOwwoVnwKBME04aoauQwCY8h76PYMd6FZdKSlxdXq572stdqt8Q1TKt
         Y9vhR13IzJ49mQ0kQ9cMZp4yyvJifcpkIcIT3wgCA8qlTRUMFxtnAQ5kSC+URvLjGDje
         Gy/0jnYEGBQITW/8Fl+iDXDf23BSwTYUBV/84vZT7mraRczae/1KcpLH4j2GZkYmu3Dx
         51QA==
X-Forwarded-Encrypted: i=1; AL+hErEclaWGZ2ncJ+9iuLHFLVkwnp0BSFdxC/20JCytTkIGBDO0I36Fu/qQ/5HNkamTD6bGB5JYgKURMw==@kvack.org
X-Gm-Message-State: AB4q+uFniHonBOHxXeOKfdwCYCbE4MT4kOSjw9xlpmYZNTKlijwbU1wh
	0kKXzYMoYbUOYlUEvEb9IDz9z9OWAphqtgyc14p6MZzEz0kFGGsxycHAkaevelMkeQAaY+LSfOH
	czeawzmYca+hW+wAhrq4cjkTBfAu3nJLLEfnW5bM=
X-Gm-Gg: AZFdTZf9b9e+3T/Hvbx6yRapNhCH0fSt/DSoJ49MNxFYp78Qq1vH8kUar6//K5vGfuR
	sa7PQL4KonNAczG1LFRDEVxDXUvYTnFKjGVMEOlcb74lTt/wYfyuH9GHK8NZhqr7G4yGP8Brmt1
	Cq9051pstqj+sGx1cK8XsOB74xmOMlvBhTLHBfVNHyWRV49+tmJObUUce77i5qAU/DkFQyzHw/P
	NGsE0fef35qWEz2YGBLJ6aWO0gwnNpMqxrYWEkdtZjn6YSwvMmC2HmFQJZdt3dwqDhO347anuJg
	DuyRttXdTV7x5UXq2zTHV1/Or1T1g4fWbqphw4shDXMsv9hq3GE/MRQdnLm94+hZ7N8+E3PErHR
	jwOBEpoHhJiOOIaBbxP6Qaq/ZyLLDQB3kF/8jQUiOGglAdKmzGHLTNGQtve3DwP0VFrecmsptqL
	hxsibwNs+5RRVZAlzY+d6pjdpiehUIqNn5Dyyc5jMd6cjBapxFker6pYKhRGPXM9gCGcJxOZxrH
	CiPypPyAoFPWO0988dRwBg97ANkRsrPs897HHFu3UwhrTwgq4Hdydzi/Sd/vcrqNdv87fPFlbQ=
X-Received: by 2002:a05:6000:4b06:b0:4b7:75cf:37fc with SMTP id
 ffacd0b85a97d-4e047fedb77mr7690642f8f.52.1796849812470; Wed, 09 Dec 2026
 12:56:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w> <20261209183228.1312235-1-liam@infradead.org>
In-Reply-To: <20261209183228.1312235-1-liam@infradead.org>
From: John Stultz <jstultz@google.com>
Date: Wed, 9 Dec 2026 12:56:40 -0800
X-Gm-Features: Aa3M54qQSDL843Tl_WeqcR2vmInQQ3twCF1P94l5iJdM2U9sVP8VZAR3Lkmoxgs
Message-ID: <CANDhNCqPNt9bYZeOOu5TLQn1Xjxa8TQ08P3_E8jdqt1EGcS9qw@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] mm/madvise: add MADV_UNFREE
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, ljs@kernel.org, david@kernel.org, 
	akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org, 
	kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, 
	hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, cgroups@vger.kernel.org, minchan@kernel.org, 
	raging@google.com, ishitatsuyuki@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 7607E14000B
X-Rspam-User:
X-Stat-Signature: gajyk3mf7s6q5i3xh8cd3msge775kyyn
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796849814-970132
X-HE-Meta: U2FsdGVkX18Of2rVKwsauxfiZEI4rCEal/zMsBBqpDGPVNUosKcXJm2h0rIG6c15QBy4jnhehxJ/ibeSK3CjCaryEL+AUY/zxttM4aPkFV+IY84KEsOcf012NOMM7i5S2MlMTxHJz5zv7Ml+AQBmJkcfjFqNDu4Rpw2cCzKXHPh3re3f4O9eCDcOx5asiHX2YSOOdvNj3X0RwWQXRoLQJcxlzyXN9F2nw1HptTckRwcHy2XOAV2n07XeQSn3la+C5Jhk0HdVYqzy2LwIRMKBqrqhD/q36y+UO5UptLvDNssKzXn3AtCgrVihsIOURsaCc3WsJqIfCLQVeM/tiWF4eGJebkkv7TlkcglKDA+Jcn4Jg70sCm+1y3MMGAVgeqSjxAj2sm3pNN+qBt/Md/wU5Hv65YFjgmBvz1Hp/WzSh3M7rwKq6PF8iWiq+TuAWJQwtXUAOUH8lIqZZGyHvMKSPpa6dAww/DnyRg5PL2yyP7k/zlKu4p/5uMZ3RLs6jS1qwgkiSiI6WWHSZlfCxonbybpGVXMa8RCTrcAzOqRspayxpsj/FqOF8Fr2p17EWNKMye1Js7tZemp/ZJBWwDegXUjc9zU6erGKuekV6v6iDTL0PeZ5RfYnR70mTTEvkwJjuwTzvfKYRkwdebyW3hF9ZJmkX8z1h92C+P254q3SabsCzV2jcVo//pZCfydrO7PziTi9M5cANhx2t9nFvEaf6EzWQ1gURVXzyoF6I99Uojdhu7GQghIcf/BG4F1d+SJb/a6lE4r+k+5HpO/U7lR6lafPooc1VgDGfo8BbbhwGb8S/ewXJsF1RxxK4thkTrl6iYDa3edHRrYfbxzXj+Lq7ElneRjJtbpR+somNcHtAJUc1OCY5ge/4KagTJnS9ZUd0boNOnwj+mIO463wpro9RMKPV/GboCa8nLwxILSxnXmZh4N2yRaVne1lfbK6mTamThKfzMnOivX/9NFFjLV
 2DZS+R2q
 m1Hf0bXcNFddtAheoF0/9qP6ZjJ6Atf1f32plaj16rrozCw1wPfvY3vOr46QLp+9IezAyQH8AZb0rwalBWdFZe5/m5Wp+xkhMWP5YUTyiW75WG6C5lJ/coEBgO0g2EH0/wxJ76h+8yf7uqPMVkc+Kav2+HicMcv2HMtP2y3DUzLMdqxSGjvl/7ED0sGRtF6G20tIvmKdW2QhTS7BbHPnZ7yWBF5juHVXH8v5OpWAHVvo+pQtQPYWEDbDWzJkt5iXH2KRvyYjVrXNwrWxS16lDf0ZBuUnwNpgxAcR0vz2HLr3cKyfXyl5rx1mB6nmGa/sJ/mFfyyJQoPisj88zkCOUAvE3FFwrFZennkXpzCLmnye95DqPc3kX4Bh2Ck4maR+nNlVnZnf3AlgYO/jbsV32H6vKc7IIPAXxtcdRLnZVIVB7CQ2JWY/FmD5SKGr9WqBIvWHW0v/DFWUgcZF3vGt3o58B2H6hauti6rqqmmcZnM1B3Vlf+YzTTou/Jq3GYpBk0PNsPSaz2WMK541MXhdNyHPQI9mAa3Wn/WmsltbAwceO8kgNlhGlLPPXD//MFrKcQ9Hw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 10:32=E2=80=AFAM Liam R. Howlett (Google)
<liam@infradead.org> wrote:
>
> The volatile ranges RFC [1] wants a cache to be able to give buffers up
> to reclaim and take them back before use.  The replies pointed to
> MAP_DROPPABLE, userfaultfd and MADV_FREE, but the only way to undo
> MADV_FREE today is to write to every page.
>
> This series adds MADV_UNFREE to keep whatever MADV_FREE has not freed

Very cool!

> yet.  It marks the folios dirty, which reclaim already checks, so there
> is no vma flag, no vma split or merge, no TLB flush and no change to
> reclaim.  Pages that are already gone can be found with userfaultfd
> missing faults.

So, my involvement with volatile ranges was about a decade ago, and
the userfaultd work was just landing back then, so forgive some of my
ignorance!

I suspect it might be worth adding some extra explanation here on
expected usage with userfaultd, since a source of contention with the
old volatile range series was around the different semantic modes it
might provide so that userland could know if it needed to re-generate
data.

Initially it was just a binary return value when the range was marked
non-volatile (UNFREE here) if the entirety of the range was in-tact or
not. So applications knew if they needed to re-fill the buffer before
they used it - lets call this the "simple" method..

Then folks proposed an optional "lazy" method where you didn't
necessarily need to mark a volatile marked range as  non-volatile, you
just used the range and we'd hit the task with SIGBUS if it traversed
a discarded page. From there in the signal handler the application
could mark the range non-volatile (which still would return that pages
were discarded) and re-fill.  This method seemed very useful, but also
was also pretty complex to explain and seemed to give reviewers the
most pause.

It looks with this series, working with userfaultd would require the
common usage be closer to the second lazy method, as (if I'm reading
it right) the UNFREE doesn't seem to return any detail as if a page in
the range was discarded.

This may be a little more complex for applications to utilize. As it
seems to require them to always have an async design around the task
being stopped on a fault (potentially even after UNFREE was called)
and having the userfautltd thread to id the buffer and do the re-fill
(or I guess have SIGBUS handler with UFFD_FEATURE_SIGBUS?).

So I wonder if it might still be useful to have some return value from
MADV_UNFREE to signal pages had been discarded?

That might widen its use for folks who are more comfortable with the
"simple" method managing things on a per-buffer basis rather than the
more complex page granular "lazy" method.

Though, I may be just reading this wrong, so apologies for jumping in
with a very out-dated and foggy memory!  Either way, I'm excited to
see efforts on this sort of feature continue and very happy to see
others make progress where I couldn't.

thanks
-john

