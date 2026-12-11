Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A53DB606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 14:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aZSxBnID
Received: by kanga.kvack.org (Postfix)
	id 9EBCE6B05BC; Fri, 11 Dec 2026 09:26:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9C3546B05BD; Fri, 11 Dec 2026 09:26:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 900946B05BE; Fri, 11 Dec 2026 09:26:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6FEEB6B05BC
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:26:16 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D88F9C02EA
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:26:15 +0000 (UTC)
X-FDA: 85531927110.17.BDF20F3
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	by imf16.hostedemail.com (Postfix) with ESMTP id 0F069180016
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:26:13 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aZSxBnID;
	spf=pass (imf16.hostedemail.com: domain of mohamedalibouhaouala@gmail.com designates 209.85.222.175 as permitted sender) smtp.mailfrom=mohamedalibouhaouala@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796999174;
	b=G2Fb7IZe7+LI03ip/AEdg3Icj19pct3d6BPliBvekXI2kQi6JzKzlB388q6fxVHJBi4YrH
	QRRkq+P/tUqVL8YeY2QY02E+w9E2hBQKVU+507UG+nP1a7thTu8HinRQ7ZwDomXF7ydwqZ
	jqHrXhVAM4DkU1oa0ffndPmESBI6awE=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796999174;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=YQeauAF0BpMgsLBHNWFpe/4K7DAXRtm8p87LHe/E4ns=;
	b=kX+hDfmxZDbDgsreMQU3Ws/qFakuZAjlXwOE5cEyz93X1h3n6mq3oAEbD2cfcuMweHsv4R
	iYZCNI+o6y6nm05Yvpr+LC5mzbpG/iEcxY8DOkQ/eqzd3KcrX+93TwJl6DRX59H1QW5Tg+
	+SPt0xO6Z5zlLelM39MTJK/8a24N27I=
ARC-Authentication-Results: i=2;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=aZSxBnID;
	spf=pass (imf16.hostedemail.com: domain of mohamedalibouhaouala@gmail.com designates 209.85.222.175 as permitted sender) smtp.mailfrom=mohamedalibouhaouala@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-9495d543b91so62788385a.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:26:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796999173; cv=none;
        d=google.com; s=arc-20260327;
        b=Bgdg9ST5AEQvSacuLvK5x0vnssN8MfJsCIQx8Yqr7NgCqbhsWW8KnAHaJ2KgI2Uhkb
         oiThPWsi5Xg3Hv+lw45BUMX32HMgeICiJA8KWJKDrch3aZw540g6oKTg9VsxKyD8+rGy
         v70eiKydgavsDYrTqkO64gpqipjwTnntbHXCzJ3R4s/7FHjlBOsrLow/3vBr5mOQCDDv
         gB5C4c8hsJHQlAdgzQfpO5ybTe/8TvOMs3i4ixTv4PL/7FyXyLpZeRnIn4qCTwVqLk78
         CDTyWuLymhoRKWPOKWaQmllmNsb1Jd3DK5yaWh0Hk191bNWpBGb20LqSQOHhYWMy+6KW
         Tk8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=YQeauAF0BpMgsLBHNWFpe/4K7DAXRtm8p87LHe/E4ns=;
        fh=+18Nz5PzWL+QRyTRP0yrZtLYNamDXHmiEV2fhYW0yrc=;
        b=SuL1fIKZL1dMMwSJDvCGVIWcNlMSQqSfoLMgn6hkEpwHnbpRsdBWgM/SFU/5/3+0qA
         7zfueStxoRZScMJE92qf/fDF63UB2DOpCSDx+LjY4M88pfx2fGkHZeqOBlBG3S5WE+6M
         fi5Z74xt430GUFmbHRUIXyvRjstKjJdviH6DUa7ozVO0YEHFdJ4LVYZ6Uri4XVDz2r/5
         JADZDv2MUWC+Dw0YT4a2lFHgowQXQX2FieWf35TV9xgZb2FyqC/0cufb1Aq7acCB4s/z
         kLke0IJZrTBv10gG3290+XI0iWinyVOXd0nmSXnEk8v/rH9ssvlhceZ8XFXnTg30dngB
         efOQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999173; x=1797603973; darn=kvack.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YQeauAF0BpMgsLBHNWFpe/4K7DAXRtm8p87LHe/E4ns=;
        b=aZSxBnIDnxv2bL6VnmK9ufw0n3Ic/sC6xu1y8EEVppcZAtiBrADWHk45om4r674HF6
         f+JzOkTQCxDnXPShjgsRX2aMjnoLbj2a9JCDWH6KpTMxTYIxm/1yX0yNg6g2qLSYXkuF
         RZNf1nrYkJDSOfGfc2TOG/kvkU+piGFyydeJuelq/6WxvR6ju3hTnQ5ZjKfw3HJxdk+p
         COI/1NE8IVJnoUmVE/FPBcrZZkrieJVQtPSXFMJ0CWeIzzzpKDywWJ3tTbft8imIXhlZ
         NM69tko5FqdeiWom7R9zOEej6Harkc/wFTvIFOQ6bu1Ej5NBN5g/S4iKHShpU+K0DwXR
         uXfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999173; x=1797603973;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQeauAF0BpMgsLBHNWFpe/4K7DAXRtm8p87LHe/E4ns=;
        b=lh/QqDmlgeyMvd2sXSyhWdl4WEPtJCgZzNGuRxEtMjigOufQ9OY2b1ATFx0Am061+H
         VNZdzEa3+WysUuOaN3OnHOH627BW+XdbSzEtI44sTk9LfgsC5hcQMyReSvzzZgw/qerO
         p2tvTEyJenxIm2LupbAwtNBhAj5xqmtNbZ53SbxIUrLHzWy6rJedtkA3H1NJyw44LhVQ
         xleD+pRo4Bdlo1pDnkLACeRV4luondC3LYlNj2/D+VITgsZPSxGtJbGa6xMJEoUO/Id1
         CG5sbENrAg9mGUyYyAA/VyyQuikePPdZNV8qbaPj/xlGXZy6uvGHj9RzqGH6c1Vv/1Jq
         pCbg==
X-Gm-Message-State: APuU4Z/UCuseth6QF3jOl8z4O/NwnllCanFaVQF7ya2Hq5otPuyqSIOX
	16irpK98l/Do2q7NLRO5vKis13AFMqkeU918ASwnrqHHQMtKzIdAwPqNWEU8xDWvHrYml8Rs2Vc
	PvjkOJnsGcV8sqezm8H7o29ADMie13m7LOkHE
X-Gm-Gg: AZFdTZedFlY/4Vv3vyuNRhvZZjbY9rNjPr8jyXmoGxc69CxeT0ZvIHwhi9q4mW/20n1
	9mxqtsn5C72/507cG+h9QblE1VHRxplrH+o5vxaY/zDPJXuasuSmq3XEjc1Y3aEDlIEIfTz9BID
	rN4nCjf8oob7lykwd8RKcWXE8YgBTen23kp8iQRi2NbKpSQDF6BY+jNJehpuO7SbxKIGWvPX/xp
	lzx7DjDYuUMBLChVwmAzfvEecNDCq4XvlnpNgF1eOwPHfLb8wmIn6XShB7cPvFC3cCECEhUtRwO
	+MpV+SFhTjbBT/UT/hOLHkjp4LZzNQXQuEaRuq/j47ouinpY1DmSrQUQ8gDNRBqynNSGvKteZFl
	6L4bQdkqPpqKUxo/jadcBvUX384jNv/70KHtxv7Wah1cMCG2adf/MeuGBNYVI
X-Received: by 2002:a05:620a:2682:b0:94a:cd76:a44b with SMTP id
 af79cd13be357-94ae6efd402mr398542185a.54.1796999173005; Fri, 11 Dec 2026
 06:26:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mohamed Ali Bouhaouala <mohamedalibouhaouala@gmail.com>
Date: Fri, 11 Dec 2026 15:26:01 +0100
X-Gm-Features: Aa3M54pstQH_5wJsPRSdl6OoLK-50b8y8AIUT2ocs5OKZ5rLIN34xSRx1_wzkIE
Message-ID: <CAFU=LzG4zrByp3=GB2vs=PcWjS81E6u9x2iSKVn-k7BGU03K1A@mail.gmail.com>
Subject: [CI] Missing dependency causes swap_entry_synchronous() build failure
To: linux-mm@kvack.org
Content-Type: multipart/alternative; boundary="0000000000005e695906625c7983"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 0F069180016
X-Rspam-User:
X-Stat-Signature: jw3ytgpc4rz5z5horcawm89c54gqynzn
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796999173-279135
X-HE-Meta: U2FsdGVkX1+EdbCzfErBPuVmq6Ix6jt6mN/yi4MEiJLqjPMWqZULvGL3TUKWXIzBQwuvPCfh+N+/YGpil5e57HkFoIj73SU5DHZTXNeT3An+dggSNrDLdoQlRx9c39EoZhh6fPGdmoNpCGJVQSfZt9mCFNIN0YSHT4a0vxP8xik526VvLv/tquscpwDQJQysHablLuCgMXJ0Ivi7ZN+1cgfIIjeFzzA8ln1nFuvWzM9+cd8bQs1zSk+B0F0bDbuJlARporaAXfT/6SeOHnQWA5Wy6yaDzl8wKZ6NpgzNmgY3ZrfDop742rU8yyMF/+8m9eyDMeeLjzrweU4yu0hYTfh/uXDasizBBTdLClqHgtgt2YpSn/nHzvPUkEAV9atD1PmuLg3aF8Ukp56UJECUyzDuJAqp0Twqv7DhaoTQBtBf/IrH3+SrSFS7QY3pZgGc0P8afKqQEuS45WG4FDq3BrEC1wTuT+mSKAIvuZkBkpzdVlisS6GyMLLAsubmsY7YMHsk24aXLJg1n19ITcn56vk3QktBaKEq0Ct9zqRfPw8feFvDJ0A89+3+jDNUHdmEjv+DsGfYTTksmXBqVJ3c8s9EbaH0vO4igQhi9jtvXwM25OaZEIUykaQxT391rhQ2G8AGFlgTBlaWvcLnQnmswr8WnEFSOEzs/KC+aXvC8gPhnIGQmFdahNjqhowNiUn9Wq4nmMHjKfDtS0N3D/KdGb1ZIKbpE9Yih5Yy1/hETUAC+pqsyOeCX7sIYwi675TjSE5V3Qf+R467tRmiDt593T712MG6gU5CD39pRiEwCLUN8JbCAbaH8l9SEK1NZIsHQZ7g4/AZp7aVFL88+ifLiWFW3FzG/JoxaO9Ht/hoX9/0xrhpuiw70NKdQBTd1PJmwE5t0PvU6SSICUUhgLvsYrYqnK2X88ps+IcWVt4TFUhMPn6UBhcscc8db7oxO7MJaQNLiZVMmlKSvB6Yua4
 y9hL7kkh
 Job5fYyRwoskBJWF1oLXIhBBrb7l8ep2i0HjfXwN8oOzUXRocDP4cybtA6rQXHOAYJypC9CuO+YfKXobbq/1CSq80bOR3dCqxF+YTUmiju5JkhgiIGqntoZcuVQOsfWBomboRtU9+mv7VOpdCnf4qCLvf0+Bn7MQJtI0rCkvp9tI9olmp23LsB7WSeLXsUw05f9ZUK8oHyH+TroNEmzxfOk9iYRkbLRT86ifk34QxgOLe1X2+WUUKEbmr8K+LtYlTNmFQHs+KmbFnjKQOlCujmw3t1ae5h9lMHU/GE9h5hTN+zBtb72u13kkXRzCUXmUCcMXfPh87DB57BpSM9LltV85TEjZ1HwgH/19fouM0hsqmENEtg+MalI9LRvfuiFV0hSpw2fWMK81ebljoBBXthppUZOxqbpijlwoWWzjA8FlZ6ITlQnqG3EHNRmNMmGwfr6kkfkpzaR9MfQCQuVnydfmUJEVnffOV512eFVWab0XeH1JLlo/BcD3YhhkazB6eMVsgOlDEo/qmGWf3ob1Hk9TAKFjSDEjzi3pVhVGZ7S0KUAu9v1d4EPLsMiRMynfTYompGd7mBvsXF54mh4n8CPBaFycu2Y1EmGWWN92Vz3EqxBOrF3Zb0+s9LPEcdaEdK7J+DpS2Y/wZJYveD6tbezOGso+I6gU7Uaoq82F1GHx4Px2LBH0vDZ3cT5FpRveN3WcebwayBUikJWonjewT6ewmAKzolJf3WLQz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000005e695906625c7983
Content-Type: text/plain; charset="UTF-8"

Hi,

I encountered this issue through the CI run for a linux-doc documentation
series:

https://patchwork.kernel.org/series/1229677/

I reproduced the build failure locally at the CI-tested revision. Applying
the dependency patch from the following series resolves the issue, and the
kernel build succeeds:

https://patchwork.kernel.org/series/1199016/

CI run:
https://github.com/linux-mm/linux-mm/actions/runs/47349237644/job/145096999484

I'm reporting this here since the CI notification explicitly directs
feedback to linux-mm.

Thanks,
Mohamed Ali

--0000000000005e695906625c7983
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p>Hi,</p><p>I encountered this issue through the CI run f=
or a linux-doc documentation series:</p><p><a href=3D"https://patchwork.ker=
nel.org/series/1229677/">https://patchwork.kernel.org/series/1229677/</a></=
p><p>I reproduced the build failure locally at the CI-tested revision. Appl=
ying the dependency patch from the following series resolves the issue, and=
 the kernel build succeeds:</p><p><a href=3D"https://patchwork.kernel.org/s=
eries/1199016/">https://patchwork.kernel.org/series/1199016/</a></p><p>CI r=
un:<br><a href=3D"https://github.com/linux-mm/linux-mm/actions/runs/4734923=
7644/job/145096999484">https://github.com/linux-mm/linux-mm/actions/runs/47=
349237644/job/145096999484</a></p><p>I&#39;m reporting this here since the =
CI notification explicitly directs feedback to linux-mm.</p><p>Thanks,<br>M=
ohamed Ali</p></div>

--0000000000005e695906625c7983--

