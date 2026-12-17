Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8C4FF606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nMhFCTGm
Received: by kanga.kvack.org (Postfix)
	id 632056B00EF; Thu, 17 Dec 2026 00:58:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5E3116B05B1; Thu, 17 Dec 2026 00:58:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4FB136B05B2; Thu, 17 Dec 2026 00:58:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2906B6B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:58:32 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AAD0B1201FB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:58:26 +0000 (UTC)
X-FDA: 85552420212.19.A90EA2F
Received: from mail-oi2-f10.google.com (mail-oi2-f10.google.com [74.125.231.202])
	by imf11.hostedemail.com (Postfix) with ESMTP id BCB6740002
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:58:24 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nMhFCTGm;
	spf=pass (imf11.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.202 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797487104;
	b=dYsqtLN1QoGJUvw992n9L5VhK1D8czWak1Ga2ODdzVlMW4Uq0v5HJwMtEOSXUNCl3q5nR1
	Vdha2BEZxBnOxCuwtBx9ZwiQwC+1XGWrteEOJ4sMwcxWAo/369bMvpxaa5RGLQU8SNcGbT
	9qJ3NTAQHCKBnAHx+Ggx8n/0UQNcOlg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797487104;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0Xvq36TPb2IHkJ/evNO+r626O07K80kBg4+kr89pY0c=;
	b=0UtfplGLyskb2GMk11Y7rL90vrPHQigfTptoJ787Gl78xTUs3FstJPrPVdyC6Elvp964Cy
	nzilwlXczSjlKJ3nRRYaC1AWtcYrieq3bzcZ7RBQr0b3t8oeRSqiJwXVoybEMfhXnsqKry
	ki0mKpOAblRRFoM/C2p7Bpys2pytMaY=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=nMhFCTGm;
	spf=pass (imf11.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.231.202 as permitted sender) smtp.mailfrom=jm5905938@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-oi2-f10.google.com with SMTP id 5614622812f47-5803be34d75so159535b6e.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:58:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797487104; cv=none;
        d=google.com; s=arc-20260327;
        b=MabcseIXKx7wqlxVanlJGdz2Iv6xDG9tinuaKuDNFrt4pMv6tOHxq1u+eLO9Z8mhJ4
         Wx2SzVEPpe4aj0N+v3DIhPJI8gUW8oVsNgLLV02/jU+pK8AW2thSIyqR6q9lt44C6JMz
         B1YHXJrGEVCjVZe90A1vnfhwT+u3PXz08cUlIo7wpJVQX3dqYRfIHSjcTW9PAzTJqLcU
         SdRhVjBOysgBG4zrugt8gWci8foCgg/P6L9xFaWSJ5GuwZcS3pt/XzeKbF+oak9rLgyp
         5Wzk7/80Q1W8aHIh93ePkadNAb7cKTiJVBWcqjLxNLUZGIVw8WJAaaZ3SybWTyijbxN0
         RvtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0Xvq36TPb2IHkJ/evNO+r626O07K80kBg4+kr89pY0c=;
        fh=JJDX3RZAYOCpplGmBEH1fw/6wrY8XdN5SJPjca38l78=;
        b=GxUbXbgobRFOXL3BSvjW7TqaoQm12axfYOfelC/EoyJ4sWcmWYEEIzHcL2Uc5zL6ut
         +Yydwl1mm1xLIs9lIopohNAh1eWvzT6WRzk1aSns0RgkghYuUX2X+5fUR3wbmmqE3Yy/
         iw2NfrSY6qbkyZAsfItFPSkF/ltRBNXvniuXARZj5mk0iwntMyc+ZQd60tiFBWkVUyjg
         7YpOePlUPGLilh+UnzOiqscrOcUJD2VpG84BFcAKAEKsajo5Ao7NEEtOE43ljaYbElWo
         QPXKAvHhjMbMm4g6H09khcgj50QRMzwnKCGRENrggDYtF8yCeT8ulHDdqhMbNyqj/vp/
         bAsA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797487104; x=1798091904; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0Xvq36TPb2IHkJ/evNO+r626O07K80kBg4+kr89pY0c=;
        b=nMhFCTGmuX+RJs2cAC/rdc56FNbfaZTl6fBBve/5ziyYt7fw7jxsdtIne/6tl2GKs8
         bGgVIMlYQ4TN6uG/0hk1qiYPt101Osco5irFGTYs4NGO3+g+BcoOmGzXW8Rotyw0lTJ2
         x2bVjGn3Mo85I7tJY++FTkwYmjX3aqKKTcnTHpD048Or7lJa9IZJ60TcXPIpX63Xpy67
         oMu2sjec1CJA6hsK/05se7Iq1b4U/rj+mNLWIcPOZB+8LkVFd4fpK/5i1MiVw0L/noJ2
         Skeuq1l1c3CUe1TjzWfdw+TDVtusIwOtdauutCXUVVcDKCNUY+dOJCiOfoD1rd+wsHFL
         u6Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487104; x=1798091904;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Xvq36TPb2IHkJ/evNO+r626O07K80kBg4+kr89pY0c=;
        b=lrfpqny/Vsma0eqEg07EwV/2t4d4l4N2AD8tjERqBlCn593xsPrm/E5FCGeV7UhsjZ
         4x54k+1217LdwyluCj2fuXbPGdIuasrNU/qNzveTyB73nrsq/qPHJworZ6nTjIa0pG8J
         rCteglRO23rKcant2jN7QIWmOXEpxVay6SwXYUzA0kSBUrbG6nzsyabsIiHr7v4w+zEC
         y4hRdOVbkp0vKII7KNlLxX4MW3MUKbOCyRLwFYjnGBoWEfAVjRatFMmrbPfQ+TjhtHKA
         m5Ub83KDM3Qq0h2vqgNPg4YW3RE7QWwjYnQt7h2/cN95dsEmmA9AXOEBdlM61X36gohY
         JyxA==
X-Forwarded-Encrypted: i=1; AL+hErG2V8vaD9Q7pzKVeMl0Nfe5moVLiSu9wumPN1HRs/kLOas6ysJrJLm0O87ysURyjSbFicJ/37WFSg==@kvack.org
X-Gm-Message-State: AB4q+uE5cgi245GJENNCuiyEbJ0tDtIsTVHHh8kynemX6YS7tZrY/z5s
	8joBcgRUm2Fx56/HuGV60dIHUZRIU3Rt3qd0t6HpTDlt2aYdtWBQCkYvfiPsBkURznORXCYSBGR
	eeG95HW7BPhysteFufiTtmWnFUyJWrAo=
X-Gm-Gg: AZFdTZcbltbCLoCql8S2mGTNSJD1Bu9iHAkYPn+DKjIJ6tKTLA9A/km9Dx1REIAwZc/
	3fc4J0EsowuHR4reg4g8KR4/hhQgyAJvrirtxHHq6RJnr+2HLjmigDEOSSyMqz38b5cV8hKnVpQ
	YbFEW+bUWiNT2lA+7LTJrz+4djo3cy2PPZGp2tqJGV64vQnwLX/AUQ7xKs2/weY6KrOQR9BASq1
	cbyKzTN1crCym1s/sUOmj4yfW5mZL+0qizr+ph7qkPo/vzXdnuTVc2TNJIYraoJZmJs7FKL903x
	Z+n8qnqOjJKSsYC6YdkeL7x0RI4EL/S6yKlMKqR1iKqIbpBG4YFuoGaekluqM9NnUki7xsc1nH8
	+95XPGs+L970w/BkYw/O1e3JWexFgtmIqBBaH3tAq7GdV8wGSztmUp8KycrdMSNFLIMOvdLRMMb
	VZEw1OygXRpCwrRO/cjWa9jGNmyPVqQZrRW7iIy6XlxViWY3yH4Q==
X-Received: by 2002:a05:6808:6616:b0:57e:8312:4dc1 with SMTP id
 5614622812f47-582732bbda7mr474916b6e.25.1797487103628; Wed, 16 Dec 2026
 21:58:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CALp19vf6zng32xdyXhDMGQWjuUd=KSNQ1bWXOyYHBX_xZTciHg@mail.gmail.com>
In-Reply-To: <CALp19vf6zng32xdyXhDMGQWjuUd=KSNQ1bWXOyYHBX_xZTciHg@mail.gmail.com>
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 17 Dec 2026 16:58:12 +1100
X-Gm-Features: Aa3M54qNtcx9Bj9rJOjcRSByfONvYAmeGMY_UeLPBQcl8Wf0M4kJl0TCfaRZFvo
Message-ID: <CANOyQmG80mc7dde8xLatT0K-NQgjAGQE3hExojwHan7O1Lvxew@mail.gmail.com>
Subject: Re: [PATCH v2] selftests/damon/damos_quota_goal: warn about untested scores
To: cecwxf@gmail.com
Cc: sj@kernel.org, shuah@kernel.org, akpm@linux-foundation.org, 
	damon@lists.linux.dev, linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: BCB6740002
X-Rspam-User:
X-Stat-Signature: jya6h6zqhwsnqr89kfyybangdpbqddrt
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797487104-250091
X-HE-Meta: U2FsdGVkX1/jxiu6ryf4PLemlDa5NJbJevaWTN2CyyiHeworF7v0JKmVF8ZRZjCTIcPpEGjDaQPRgtEvZE7X1wMerB4o/V9bP35rIHB7f/3mhr5DtuhVygVX/AOsZ2DHlNzv5Mo5FFJTNviCWDGXyIjavhh2C4PvIGVmtUAnjhx5RuCKzhnolgZ5Mj2N7n0UvR7JMmDuJQ06TMpcDRsFmDDYB5cEKy4Dzr8zNHqpWrLe2qmw/VBjOEMiENUnT+sNECWyAaTGkfee7h4DVBTQx4p4ZfYLmeYwwmbWUEnNJtd5AoBl/E5qJuf7tjICz63aRpaVLHr2tP5n5Gydjonuaiy6WTXjiK86pxzlQTdUpb9827tCjxS1lEuKYmwxhSVEI1u4zCKOdEyqW6ghcWqo9aCtTQBHuv3idKoscUhbwusMX1JB8Uhio5h89XPeRgN59UDcOHAnXD5xl9rHmVXNxy2C92qHSDKttul+QUYx8e5Q3Fc/Y0ceBCk0oOh0TW5mY9BzSCXRfHGHp9I4QDLFU5svbnDmbv98hCd31DBPO89jTIwxwtF3igJzr/yzl2j2sbVdOITMfl16VqP8wQHS6qjBtuS9ebHPj5QX5pGvsLaizaKX3PfgRxv5+iyyvnXL6e3gQT2UwfN0+WSzeI0cp0wg9yXI6m0uE/fAG/X3nq/NxOAdFSwFSSg7VwKbGnqZKjVRXOj/WXcDq78MQVZcJ37ozZc9qXdB9/1TrJukafgBiks6USLQeaZO3AqMJLAW4RJbq5GKCSw7O7XheZkJ5T6ETp+NHZEypd88QhwBzAMHAyNYd0TT/FcV6BNzAjMuM5x7gIRrj+aQhCyGNvyWTbOsMViDum5uj4OoIQ9x1feo2hbqr2xWrLiDVKVjou34E3/qBVC/yJB34flO/jGXaV7wDtffJYCE4vOgyY6KNrwbS/7Ku43dChs+T/pPjB1KiM7l8ypfZ5q+BUb7bk8
 CvCWeGZO
 jQI7tDJtvyHwz8HkbZouZcfh+Ap0+CNDjulwQYmlxI2jYGYkL1/OZd8zLA6mATCuqtTUn7J+0PIYM16S6AoIN0KfsNzU34aOeWYdytvD4D3/N26KUpHJwv057oAIQe7Uy7BUrNwavx/L3hEg0HjaAYcQOqlLJ1Wkhxqiq+xCjef5Fcl2AKL0DfRCOh4nvU8WHilW5hulef+o7UM84dx6Mk91yo7G7APL2blU+IV1fs+ouLuqTY/rgWc3GVjJ+ZItD8eCYCih6w0kZHsO+873ypU09I5z4/mz8Y1oJ2jMr69+aWWfuju/IGygO1RcOAp+zWAz8bdHAuukrZrhvwSsHFihAp85ot0ne5Qt4ZpkXH/bJUTeJ6eceKIlgzE3coJjDGA75aEMXUIYthn8UrNkMBGzUqCuEEIg9qc8EHn9KW9dJyIEyTWyRoPfEpmfo7vh7bHSGyNQ3Veqi0q8JJwH/ioekMI+YxRzbOnLJfY2MMDC06KbC7FX27GdEs794ANu4mv/UX7uwIqnqiU9a4s8dzdhT4H0fsFTKT0NFbrfnhaiXJ4eZp9cK4KgOidYKPJq+zLM6CFmDeavvW9MuNzQO7SclH7gZ3+YSlSo4iRqVjf4AGntC3inly444lEju/mcSOHTSclkn+rv2FENi5NbYQAr9KS1D9wlQtTcf4SER5+EfniYJbwxp9SXBj684ODoT0+B2yno30qMXI6E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi saiph,

On Thu, Dec 17, 2026 at 4:51=E2=80=AFPM <cecwxf@gmail.com> wrote:

> Changes since v1:
> - Warn about remaining scores instead of failing the test, as
>   suggested by SJ Park. Drop the workload exit status check and
>   the Fixes tag.
> - v1: https://lore.kernel.org/r/CALp19vetRnyis9hqRE-Mw0FXjYPn-0zDZXoc0xiu=
J6z-V0uUXA@mail.gmail.com/

As has previously suggested, maybe we can leave more time for others
(say, one day) to review
and comment before posting a new version, unless there is a particular
reason to expedite it :)

Thanks,
Aveline

