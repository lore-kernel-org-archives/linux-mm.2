Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54DD1606A330
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 07:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9NCRKIo
Received: by kanga.kvack.org (Postfix)
	id 2A1256B05B2; Sat,  5 Dec 2026 02:28:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2519F6B05B3; Sat,  5 Dec 2026 02:28:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 140616B05B4; Sat,  5 Dec 2026 02:28:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E687A6B05B2
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:28:28 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 792FE1602E4
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:28:28 +0000 (UTC)
X-FDA: 85509101496.26.A0EF9FC
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	by imf09.hostedemail.com (Postfix) with ESMTP id 9AF4A140005
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:28:26 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=s9NCRKIo;
	spf=pass (imf09.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.214.171 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796455706;
	b=eRvYzzpplMyhOZ68m2+3oDNgNq7WOQdVnLFgG9Y367drjIhSExHs4x2DWqLKwR+BjCqipt
	dLXopqIrF3wLW/rzKIHNHMcJPTHqACVN+ICMC4pak9fvKblfO4xOjgac17otx8xOtwtgpn
	5EvFJzVfRs0BUTS22Ci75sywLiah8do=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796455706;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Rv9UR0P8z32zY+yqKdlLqo//0A/qudm+PItoZ+UqQAc=;
	b=gW5sK+M8uDCMxyB7Z0bpMeKzgLRVWOlTteyD+/ZMrYiGlUyxyVUloA2rwebRpDUHoJe2P0
	4b+5V2YHkYWtK8PhXZEIlxbWcuvvgTxRx9O4L7Jov10bec9qT31k0vwEKB/c3wwTnh3S1X
	WF+MUkiUT6n/2VGzCDMrcEFdP2glhV4=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=s9NCRKIo;
	spf=pass (imf09.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.214.171 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0458cc9easo17723425ad.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 23:28:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796455705; x=1797060505; darn=kvack.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Rv9UR0P8z32zY+yqKdlLqo//0A/qudm+PItoZ+UqQAc=;
        b=s9NCRKIown3W7RzQsVv/a5Wpr2ZGVERHXL9vth2qRrokgZWFgbfLkX8mGxzvDFgYQm
         lSPwavtGTaQ8tGC7lWYOLZsxoFWMA7PqmwNkMqTFguJrHS+9SARZ0S/JYF2ZCgHmpgCI
         OIzjajWeqV2+7/SSC1UUkJ3Clfo2dSF4o9VJcYeDw9pWVoILXM4LCXpd926sd0JC9VtS
         JRZyNAEar6EjXfl+GqTFnLyGnXoacM9HPM2fbBl53Ek3Zqw83djqwaqLqVcTGH7H0vSx
         vuQ4stU+dZ5yBDIZZW9U/ewvtjcLvaiRNe0mMCh/bsUgDBo810HWhDetKOx2qpsC4rJK
         DD/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796455705; x=1797060505;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rv9UR0P8z32zY+yqKdlLqo//0A/qudm+PItoZ+UqQAc=;
        b=qA+VtN3TJYPt6F7VRsSUcet8kB2js9Cyaz1KAO8Zf4sEjY/46esMxW7wTgyyafy6gV
         wM3K2+VVlNp5mWxLka06mtYRbnQ4EaZaiNlKW1+P/JwrNCoO+1slPPox/jaaoNPuxFMG
         bZUa/JbwYd5wqKZK8/LLEXOmv5kL+CRzE3pz/fjhdqXt2vy/62/z5T9XI0+227LGOIys
         qKfcQtXiD1y4w2L07Ns5bxBU6g5vnLmfMaSpOKZVFRIyTlrUmck/JQj6H/KQtuK8F6RI
         nUMBirpIFgjBj159PcBK38v7e3pzVz15CW+k+Puxv/LQ05Qr8S0tpPPiTrLgrhhojyCL
         lABg==
X-Forwarded-Encrypted: i=1; AL+hErGOetCx0ya45ai6HkqRj8tTBP7uuWcLpGDUc5GdTbBG+DaLZCHIfSN93m0FeWqwOgMCP4xZ0cmy3w==@kvack.org
X-Gm-Message-State: AB4q+uGbWGo8FryJkd8c4inn7U/PqhpBpClDnArnVannah0gZQ7cJZkb
	JpStUUchcqXqw7kxtdJMQwoLxjPW0JEBATe0lvhRiGvZD5l1QU9BKK0Y
X-Gm-Gg: AZFdTZexpkdp+F2j0B0iY8ozQP6Ax4ciDewbLg6sbEobf8bK+thwAZMh05uwH9kq4qs
	jk9a1FfpTVb+Rg17ZqZ8y6+3yZ3j7JWYWMj4hmy6IU955GpiZyEiUbK/9iHYL5IXjV0l0GSj8KA
	bcHunVSzjYpurzGTUZmn/oiuFqIdyJRcLA6sbKl9/0duQTUfE1XPlxT6HY3rBVfmxbpGj3qBW4p
	Qy19Tzs5dsg6ZAqXXWgkV2wTAfd431fuUonY/X9L736I5oYuE6bpaf8wWfQsS5QRPKeAtrwY7Fy
	T70BPuTw+Dhcs6tfkWn1eIeBi3NJEELH+ukGLkQ7pzWa8Vgc/pgiIglll1u++nK7s/I6UNomCVx
	btNdqiKkO3BsdHiFMvHNiw3p1sPvly9g7TuY9ujwKOtW1qcpGmc5WK3Odle+asC/0uQ331Vhnna
	RKcD2gH9Tt3E4USHWr8p4KaDKELDoEdzN4FxIVlW8nR3JuIK4TgDiVwd29pzWZ52QOKv6UYr7JB
	i8YL8uBnMdgElPJbq3DbU7aKGz3RdQViKLFZTWydtRAi840p22AZFXEmW+bbOdX5YSPdUqeSwxv
	PfmMA2yFE2LG0hEezJLi9nSb5HlH5DZTYwu+HyHsAyiLfYKeA/rtnLUPwaTQJKsRwcGPPYcmu4i
	KBWSm1sDYlMsFfZv04kjtLZu0EQs4WDQ6lQ==
X-Received: by 2002:a17:903:3c65:b0:2eb:1bba:abbd with SMTP id d9443c01a7336-2f1ba24e67fmr39667705ad.60.1796455705204;
        Fri, 04 Dec 2026 23:28:25 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da99sm24240345ad.11.2026.12.04.23.28.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 23:28:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 07:28:24 +0000
Message-Id: <DNCMEDJNMXCD.WDPN1I2297KJ@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <linux-mm@kvack.org>, "Lsf-pc" <lsf-pc-bounces@lists.linux-foundation.org>
Subject: Re: [Lsf-pc] [LSF/MM/BPF TOPIC] Intake rules for tool-found bug
 reports
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Akash Kumar" <meakash7902@gmail.com>,
 <lsf-pc@lists.linux-foundation.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <CAH7bVTvP_-zAk8EqFXmMV5yvgETeoknBL1PQHktLaxvws3yCOQ@mail.gmail.com>
In-Reply-To: <CAH7bVTvP_-zAk8EqFXmMV5yvgETeoknBL1PQHktLaxvws3yCOQ@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 9AF4A140005
X-Rspamd-Server: rspam03
X-Stat-Signature: ikxhcjg56cspyo6tdfu5sjns5frqumuc
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796455706-532390
X-HE-Meta: U2FsdGVkX19Qrgo+hCNsNLR7YMRoooDHgC20ND6FG+lh51DWJrXbdLRyw+zdsef94Wic0NHNanOCeDv3TjFtfGoqC9yLNvohFQwYdfi8KFJhyeYxTx8ttBBeDzwmWllARUI+RVMVyyk1PXiI1eE1yysKtwvMGq6pIWLdqqcV5RQSC+vTwxQsbGnfbl5CgFXbpL2gc0+Q1l1Y7TT7yjWDAzTiTew9w9gGzjfLlGnSfmtCRerjTBr7qGJRbEuS2EkmmGn+KqVvBW6UBy8P9QRbPZr0x9uR9+P7qDHbzOw0a2tITgRBYLOjBlG7qFyDKtX5TKBo2jLMVIc4CGgEXbAIofgSdffk+KRqrGgEvW/s5te+f5q5s5nPuk8pQYMIORl296+o3MyVv2f9K8HVov0Y67B5fQ60dbN+lg08y7ivGL6nPDuWGz11dRyxid9FgHYyHWKO9VBrsxrhXwueCSkWY5/7qQqSK1aLNo1NeyLunaDr+7pKLRrBtAlYBRtoar2XTR0PaG+8TalAMNQHCJEkK7zqPE5QIYtmQ+ceCXV2foqB3U/Jpk+RxnmSW4dHyanzcxwk+0jViN10wTP/5o+QG3Pq/Vchz3LWtLgwD0Sbcg5mta+hqNy2dHDvjRpDoBhbiWxYNurrwqnSk7yBXhsNM6YCeIqzdArGq3/6NCmmJ2Z0605U3uoB7P2WiD9ktII0v3AhGrsEKMbXYI0vCb4fjipH02CWVaKByau/9ofKXgsxlhWnv8jRg9HlIAeEN1K4S0aAoV3GqcYG16HIZPHYszBnSn6gpJC7+prVyxAzNQ5qrBsIQO5YX0VeQHJ8GDsdyXUSJSvaWcPkwzeBqfgjevDGyJ24D0hN9ynfZiBTjdLcvv3oMNYQCLQjLhxwvM5u+aN4yzes6eQHlyWrn30PrcKKy44QN/8LZHDt4Sj6kjm3BcljC3vE7Jez/Br/1gf9hF+6hzBUMpF/An/KX52
 r3VZxYx4
 1KGlaFu/30pZQuEe/q4NO0gDPzORy1GpiRcP+hnjnFmMP1pceSV+kBKyghCzUtmmaWuFF6eUh9KuTv7zIiNco9O0Q0VLiM1n5qcqf9P0u9y90lVnjMqbeDadevjHgUEJlfK4vA4/+u/u13oKSdNDIwjddyNbf6zJxQ/8LURyhHc7sPfNmORrnk1GbpI45xwHm7dc2EoJ9BIq9Em/aj2ZbudA0RtVIsVSHHPvOI94jLL82x0lnCALwp3iGJ6dMSvFdAM60l/liXetYVvimPiAHuU4j57Omlqeqdqksuq62h50WNRRraEk80wlyFOFReHLUKeTQhtwN4MyT19d6WbmP2mv8LjKebwmcCWO4Xva14sGTcwVAo9CAO90ilFBe+pvYDnB+wnSCX2rTwv49kuH/JKy3nf3em7ax81R41xa3VsRQqULf8WdKuJ+T/rB0KHlH8Hd7sEpR2F0xMvEYvBtrDNe/8vx6qg0SaXVS7P/7eIoi5+AXBf5XuRFUuX/1TCW04cH54tZjJOlP0emiltdkNoAj20SF+QH1HPlJaFMMshmoDIhSRWEYysG3OK7ts+Qn21cOJIQEVeZCCPPgv5C5LDFqKtHRlIEfKP9J/0EY2TVKn13rjEreWHLeZJy09QaivwHH2UgBbaF12XtylXEtmA9J+ypLXTF74fHJKhYI/00pijmMBtTClfFfxsTCuJPbqD5A84PhNN276Hw+eGsMbUSX3zUcPJboy8sH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat Dec 5, 2026 at 7:22 AM UTC, Akash Kumar wrote:
> I ask for about 10 minutes of data, then discussion, in the BPF track
> and joint with FS and MM, since syzbot reports go to those lists too. I
> can post the script and tables to this thread.

If that's your way to get an invite to lsfmm then you got the opposite.
You're banned.
Don't send this slop anymore. pls.


