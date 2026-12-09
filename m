Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AEB1E606A320
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 02:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zCOi0Fim
Received: by kanga.kvack.org (Postfix)
	id 8E7026B05B1; Tue,  8 Dec 2026 21:06:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 86FCB6B05B2; Tue,  8 Dec 2026 21:06:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 738146B05BA; Tue,  8 Dec 2026 21:06:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3B14B6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 21:06:53 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B160CA7984
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:06:52 +0000 (UTC)
X-FDA: 85522806264.05.D3B42C6
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	by imf25.hostedemail.com (Postfix) with ESMTP id B8B2FA0011
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:06:50 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zCOi0Fim;
	spf=pass (imf25.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796782010;
	b=KFuiOCLB3P0qOI8s3NLo7YEbReVNnu6Eob+NQh2RtUVSERXK+hG2GCvYXj35kY4RgDEWrW
	KPm/iqYytLsOoSy4ckfOBfgUCdJPs8FuMw8VeV3c8tjRVlzIbRbhYu8tD0DgFbQHiym2vl
	oeqAb63z/HukQcF2ipBWQpH8tIR0gSw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796782010;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4ACjfcX4MlbZvnm4j7Q7hx1RZO2IgV8vZX1bgk9cE1o=;
	b=ajwR185CbSL2YQBXOUJJY+ObiKT6DPn3QhbtVFPM5uY5iP1peBTEfy+7sn6bJGoRaU56N/
	RrLXAyltNf6JMNVuohMnjL5Fm1STQL2gGcy5IWJ+7Gg0tNPTlVtQ0TAch2ulAFeHiWN+mB
	YFbAh/QW75y6lEKy2bgeCPlCymSNreI=
ARC-Authentication-Results: i=2;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zCOi0Fim;
	spf=pass (imf25.hostedemail.com: domain of nphamcs@gmail.com designates 209.85.221.41 as permitted sender) smtp.mailfrom=nphamcs@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so275578f8f.1
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 18:06:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796782009; cv=none;
        d=google.com; s=arc-20260327;
        b=B2YkDjdh/8iu0DQhM2L8GClK5OjYj0QhyqJoDuc5ZEX5Fdf2z+tRaTeaBZeNu8WCXG
         5wwD+0R26S+gNl6Hmkx1PY2TN+B8NYpGa2hoyxKh2lPHWqJU8mmdw23V/7sFaArjNprO
         cU5rcqR49xakCcwMcRFX409DiVDFkrL2smwpOdk3cFYGTSLYIkvH41tQePUY6C4Jx7CF
         3bba9zF25j/t+5J/MUkiVvWfzU+zXBHq/jDH8oLQalAQ07aXg54Ep+BD/CLakGraAus+
         IYL3SI07AVnqy5wjpr1QDJNMJWNPyEdRn/cse90etNzI+2J4kfo/OMLHGyi/aLYGfyRt
         jn2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4ACjfcX4MlbZvnm4j7Q7hx1RZO2IgV8vZX1bgk9cE1o=;
        fh=C46ofWnlmA6+xNDOvneqO1E7QSHbfDwOBy6hJbczpQo=;
        b=mHUFeS6e5GLiwlJy670DkK0e7tdLKvyCAA+OhtZ2KzUyjFbcjBO23y89tqOnpePyzq
         RPSzd09leG2YJy6APS3jvD+7wyy+3Cwisq4Wpq/Vzaqz7PnmcyeehKCr59x1JaJyoH+A
         2JtwjE6fI44YyZvrvCGVTaH/av6X2tF6+ARhhNkIi9wPEzJUYrCTFtsG81WYTgac+2TS
         CmyFUvaaMFQQRzksNyCens9CSJSArOXh3oVJV/1H03/Q/AdvSMsSOPf+QYMRspMQRdx+
         GECBnXEWRyZjM7DT3ZTeNcJs/WYZ/RZuaTSWUd0H2nmIy+mLHfI7KZyEDjqbSoxYatfN
         WGww==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782009; x=1797386809; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4ACjfcX4MlbZvnm4j7Q7hx1RZO2IgV8vZX1bgk9cE1o=;
        b=zCOi0Fim+yueK/rAFI/6II0t3X16C+XmO15UngyS5Gca3p6Xd60Q9XRNIeLJOftzjg
         rzqPlWB9kif93704+aC6+HKyn3dM7uXTU6c6n1d7cGUpQqoleNdhNLqQJcLLPg8GksuS
         SC0kwL8zp47z6GPhdLIVowtbbC9FcCcxSojOZa9bgaa4HBucSY6eYj9qEvbnVd5DQlzx
         6BA13BjGpSR0Jw2UpDw5oSHrifASdkP2+D39Lc56HqWGDU71XdIsyRnK9TPmUz3guxTB
         NjgutOYSkEgvvLS665acw/zHNfM9AuO+GurlQoeTu2DMVF5O8blz63qRO2UnIRQfjAQw
         45ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782009; x=1797386809;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4ACjfcX4MlbZvnm4j7Q7hx1RZO2IgV8vZX1bgk9cE1o=;
        b=AcRIxVubCYFEUMBakKEAcOyOjA8qdxAu78vC2Lxg6M3C9+/SHNQ7b0ieFlToSj/7cq
         c4JChVnrjEuVtg1uyhhwwdAt7stv55Qr4ol4hQ5mRjyeuPNkdo+j7+KBf/MDqM2V/we7
         Mlvh+Jrus5eD+q/xws02g8boIS0Qk+L0uCJgeYcrhcvN746ptjAofTSYOOdXiK6liQMr
         hIW+HjpTfZsppP6X2R47TGryym9QhCmam4SzAZsfeoWhQ7R1WGejEfqwrNWeP9n3OBNN
         ZGSQa3lnLU/HaixjxbVrb6hxhcRqc/VZ0DEU07wP1XZAzlgKU/72o0tDoCwrseBDIHG9
         BNmA==
X-Forwarded-Encrypted: i=1; AL+hErGbwzBHhcCwLdNKHbMYOIeil0WbqC6iLnlxQvye+QNXp+DlBFVsgzFkZTj16dolj4PU0KUvLX/AQA==@kvack.org
X-Gm-Message-State: AB4q+uEzMTjaY0y0Cu3yTJyo0lmmEv4+2hqO/CoUHCx4UDTaaqPBoqzs
	vfFVphgY2pF/tdSkngmLSFiFeLEJBA/2UnheZEJFyTfoOKIXIKjfPMIqX8s3AdLbivbnoVTzzNg
	XFVEn6SGuoxzYf8Ki3xChbvSk/CqvGtE=
X-Gm-Gg: AZFdTZf1TEDXTTSdq3CCGUyNNMoyvsc1VICobWc1tbu0be2kZvvIt8/LqCaB8e5yPC+
	ydRX1/lazFYgBYPgO04CPVX3qw3fVEEgFVWAEaTutIsJYB/RqPahw/nYcPKLoyFwj0eXruRTA4i
	B3P+CDMIM2WAvUL8ZwnW3c57/+OrFmLNJbSpE/rbj2CIcUuTuRWSvYISIiUhwJUmQpeUxM86SPC
	z51ZKpgONWBvYnCRVFstajkgzkabyGbMq5fHjghs/wnNwUluMJ5/Hb7Rd6zWvgVF/db9O7wnQFR
	W37ULs4qk7Sp8j7SIgvNn/3+UyepPt2aGajLi66/bZhzlek+CcdM8aWCauLddbwZcmT9WTT1TcO
	P4Q7WweCkAosUovA+qhlr8twPbdkpKbD4FRfC8MGYLPwJAFaAC6VwS9Dq260DP6ebHKJZVJPT/z
	30lEDO3KHFXuyTnZhpUronxl0RpF9NTHVBGXiooL7rdHLt2MIoKH6u
X-Received: by 2002:a5d:5e08:0:b0:4a7:ed95:7c95 with SMTP id
 ffacd0b85a97d-4e04b2b844fmr2311020f8f.51.1796782009023; Tue, 08 Dec 2026
 18:06:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208222554.1468689-1-yosry@kernel.org>
In-Reply-To: <20261208222554.1468689-1-yosry@kernel.org>
From: Nhat Pham <nphamcs@gmail.com>
Date: Wed, 9 Dec 2026 09:06:37 +0700
X-Gm-Features: Aa3M54rd0LKn_JVa48Q6LW_UTeX4ZjJdofzAphPCU5qGFe8WJy7-7nFFRuVfx9A
Message-ID: <CAKEwX=OORHiwB8RNXFYxPfbXVb_fqDYsW8cgt0ZOtmvh=LYcHQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm: zswap: Rename mem_cgroup_zswap_writeback_enabled()
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	cgroups@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B8B2FA0011
X-Stat-Signature: nn97ufcsbdic9x7mgio9ujtkspxzwxqg
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796782010-383614
X-HE-Meta: U2FsdGVkX1/fit83hyDU1S1l8dOVPt6t6cFKbEH1i4ghDn3CernqEH47ZPPlgAvpY6EI1cjxuZ/Vl6YAlri6YPwUMvauaY6vo1WyoF2i+RrVQfFmgjHdRMzLrauGhZ2iuWx32iEnvcgK3wTgt2mflG2W6b9B5MlbSnmGfvq+EVbB5mgif5Yw2RxTWg3+SZ8hqP2R50W99NtrlgSX64qociWyXoTSyZV1IL73VHcZRRO5/+W8z6x4yUcs+su9ynKBknye6kto0zXIWgs8HWv6b03HL6B55sauQYkAX1FWCHTFyt7u1V1t0BNzNKNRCIBYwDSOpDV3DDRJjuyuQ/UA9KjvCoe4NrkOdTcYb00wmukyaB1135PQaBnkckZTRxMm6hup5Rr544yJMAC2wVmImBCVJ5ZwgxzumgcWwLAkkVvvRl5ebGx+MsjnrGfH6M3pGUXQpBUfgBlfBZCcIhmnJ3NeSbAw/6IZDXIQPNEmmtFDSWmahSbc3r23qN5GPhnqbn3C42E2t62JIrwreydi6aAKtAZpbivV3JnNQlTAsxUkcfIgzAHpNT1xKmm0e8orNoun9t1Ve8F9mYUBFQiY7vSXKkd+8KBiGykcgW4YQulpZPCtfZwxxqRkupvbS2NHTVwP1P0s1gwLlxi/HCS6XeRGIBdIit+Els9TiIw0/qTJmzjpPvSetBLn8rTJESwRDSXljo8N2HxDY2dD1aVwbaCyxnWJc/llXxAunt5cacZs0RISMegDs3s3bjaymwXB8U7ZOoq7/SXXaXFinJGh+O88ozOqdbYaIjFbEhjE5TAGBgb1Xx5v0g8G6dElhj2v+C2WHIFhwT29gQtkNiisEsm5qg0A3Em+960QQNK+GmpZ0n/LzRVr0w1lkLegW5AoeIXELkWrZpw42qk7SCiFp5VYdOQN79tpFINa77nHjVQw5fU2kZOWuvQrxYqRjWPfdyTYWcqeqznvY4GUk2T
 o9e4BsZk
 KePHpE5EikziAZxkYlJO199Ajs2lrQPURRisa3KH+JuyLZaPu4kpNjdH5vRwkM1cEyiTsKmjkt6jOZl7a+SRdMTxTow3x/PnyJJVYDjF8WJoSKy5pGsZI8LSGGYYrC1j2e4Cf30wUP1HmgwniUaizyh5znmfO00slSSXN0+oN0ebgE4R/p4Gjl4Tglex9Wb3WDCoXi3P0L1gCNPDUjNvsPHui00nwGnkCxvqA1UsH8GxBEyPy69fPhbY1dvD0lESOBBxenwGhvU4CUscNTClhsXBDqc2y5PVyFYbuUQQrwkZ9w0viqvmRhyZryqAsRCVqA7vnTKettgMyF4R4tiTUpuULoSGR0DSn+gmPlfOrXjwyDPaQS1TKzZksq5d7V8/9Nbupm4mF/VNNPW4trg/fiDHm199GZ8cABTwWUKwXvPMt9u+YX0NcmMie7vb0ivPJFdSvI1vjsk9CQEQJs2DGh1C+LURFDc1Fc4A0R+7Njx2ts5Qsl20Lj1aciIKGTKt9sV4k9+6RCvMYhiouAYPinafhUma3V1mDu+/fYcwd5wY9pvgar/Q6BO3y5kCurKFRuIK7vlujrh6GydKV86Tsb9c8WO6lkolES8lx7uHoiYg3PXx2iEVjUR2+Ag5BmxhgzXfJ+ZnMOILsBJHScZm1iLxdgNwhVEpzqdry3br6VsZkDWZZ2ZATyUIjubHAeEPJZLqL5USmfVRP30rI71xnzlXLMQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 5:26=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrote=
:
>
> In preparation for adding a folio_*() variant, shorten the already long
> name by replacing the mem_cgroup_*() prefix with memcg_*().
>
> No functional change intended.
>
> Signed-off-by: Yosry Ahmed <yosry@kernel.org>

Reviewed-by: Nhat Pham <nphamcs@gmail.com>

