Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C364D606A33D
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 09:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MuBAH67D
Received: by kanga.kvack.org (Postfix)
	id DC7FA6B05B1; Mon, 21 Dec 2026 04:21:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D78EB6B05B3; Mon, 21 Dec 2026 04:21:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CB7696B05B4; Mon, 21 Dec 2026 04:21:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id ABD0F6B05B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 04:21:57 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 20DAB1C50E5
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:21:57 +0000 (UTC)
X-FDA: 85567448274.11.97886B1
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	by imf17.hostedemail.com (Postfix) with ESMTP id 3ECCB40002
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:21:55 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MuBAH67D;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.216.50 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797844915;
	b=aHsoAeA5AL2jTFX5IJpaGFoFqyu8XxF7E9hqEfkgstYOg27cdJXZkDENOWjmNtbmeHp3Qn
	bGXBxTQcIwKOlrmGv4FZTvYUKBApAPL6lDHwHydKFJYch0+ICpI3ClT8OhtNG96pl6xx+A
	BnkYmU/TEn5FdfMRyIFpxWRV1k+v+DU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797844915;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Lk95l/a7rqUJgiCcUh+0HR/KY7IoJFWtaUkqFWmysxE=;
	b=c1WCaLOrUg7SEslfHpvehMPoGZ60hP6qvRuhDfCRxIGtZC3UWcRs7LnFBXMOC852vx8chz
	kmP+5Dztfhm296YdmnBs/2lb810Fc8yZLO0FC9UZIeFR0uKJnOVUgpxpfdBmL45UU3DSTQ
	MW+mkjZGO9dAcak8ZznURR+R2rq/FOU=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=MuBAH67D;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.216.50 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso370339a91.2
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844914; x=1798449714; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lk95l/a7rqUJgiCcUh+0HR/KY7IoJFWtaUkqFWmysxE=;
        b=MuBAH67DQhl62fxI6acwfcJEaOF4f6Me7XAQHlu4IycCyAB+dBtb2ChmNmcd8fOxYg
         IGjo1QSLVC6pAM6OlYuMF2WkomrzE+a+02K92lU4josON+qANMpOx2RKJMOWMO+gV+VV
         0UT5NY8rUcQPOSliQ5ziZtgdLX3Gha4w4eq1A7AqyI0eg6RnJiuuYQsP/pEWvigEGoZg
         Mum7UQGmxX0cwWtt2JIiMVvO05DMfwTWV08xyaT7xWdUr/Ih1OiMhOidkqMUxHUXOoWV
         EocS/ZIyZptLQkwidtUD5k4Q00rIT2qW8fL7uA+xSkei8andQXzv081vqRDytpBYxoAW
         78MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844914; x=1798449714;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lk95l/a7rqUJgiCcUh+0HR/KY7IoJFWtaUkqFWmysxE=;
        b=afgEvzcGz9192YlgAMarN8B0v0SPCSjUayMMlpy6v/4Ddo1rHXWu0rZ0W3P1HeMZ2G
         ZahPZYfdY9mvKNAYmUCrGmXRs96rsMJId7ZU5fkgXwWojx0h4P7Kr6wg5aBL6DuTACbr
         d2SXAit/8quZmJskorTnGncE5l6ZIOu+9LgIW8rZ+35zYtSaPWOUYyfkTuwDiewTUGPD
         b6AiuB4diee6Cbm6GhPffMkEtRWYBN/GSfecniRRjdbncgQMtOMiPBYlSAIrcOeG+4Sv
         bRKwVrHiP6V1AQ29aSv62oX64Zr2MTquklMjc2vKcshb8cuRON19fiGTwNMeeskEADzU
         4eXg==
X-Gm-Message-State: AB4q+uFKK9CDvV1DfKrz5TJwj48kRodiOgYU5z2qwllrjJFRFeKD2Op7
	NjcBALZvN999cm7UH1LIaQfPiRjvfNfF62G0qwDlG6jA5Qrt/rkJo+cYbjn3lhC0
X-Gm-Gg: AZFdTZd8KF2TWV+/J87te3KAQDLAVEwic4VALaZK12O0ygrJX+EmnLHV24/R/QmRdEY
	4D4PVQ06+Q0MXDmvfATvrkuG6xd21PjBaBT6CvDNxez99yaokX4VyXeUKqYlI0l2+3dM3Tm+Emr
	91YEYeqG9bQCGNfj2Y3WNDt1yrv51L5U2I8VtcTizbwbHfo5kNAoHU+YyYwvVFrVraXpIhkyW/f
	OSdu3XSmCc/MKyp8m3FAwFi3JDrajDphprJdC9d/vy7qSnv8Sn+DhqH6aSrzSbq973HOX3czMqd
	hXGR6Wr0CYYd9TZXOt0GKAGjkQac4ejB1uCQOWSgcmcwHFNEcasZVNOdFxV/GnzSoL5A55KYFbM
	DRIjMQIc2G2ZBUDcsbEriClnhSBhAA+5oFAdGGcrx2iM0xnl3yKz1A1xu0CVaSK49gOYWx/7tlX
	a5pgJ8zrcrdsgcn3dNvSyBIx7OUHdsyv4biFTdAQbkrpkqd4I8NIP93gFFhmDLXQrxUt4E00/n8
	icbBvClntrAn20sm9GRLWnxou4n5lyuF2xQOm3TXpGB5tHF6YsatezJES3rMMd9ameF2lFHEA36
	PlqaO80Oopnj4byGU9r5A4bXWfqhAsvzTyRo6OMiRM1q2Wi3a6ih7u+uw/AYq6y2M9nTG36RZT3
	cfmYinw==
X-Received: by 2002:a17:90b:1843:b0:3b9:7539:240c with SMTP id 98e67ed59e1d1-3b9b4174883mr4229861a91.32.1797844914044;
        Mon, 21 Dec 2026 01:21:54 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529bbsm5010439b3a.23.2026.12.21.01.21.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 01:21:53 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Youngjun Park <youngjun.park@lge.com>
Cc: linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] mm/swap: mask the off-list bit when checking whether swap is full
Date: Mon, 21 Dec 2026 17:21:23 +0800
Message-ID: <20261221092136.44915-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ayiLnOAV/tueUSia@yjaykim-PowerEdge-T330>
References: <20261220142710.2727-1-lianux.mm@gmail.com> <ayiLnOAV/tueUSia@yjaykim-PowerEdge-T330>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 3xsrq79cimh4zeg1sz8huwwpz6wsnxo6
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 3ECCB40002
X-HE-Tag: 1797844915-679720
X-HE-Meta: U2FsdGVkX19ZsLWCvF16draeez92sCoL6w7L8v4aECLz8HUfVmQ2ZnI6yXFwk68c+wL6CT59FT21jIsEtNXDlyq3YzkBt9j1e22PrUf1RQC3ktkp4kwp4HqfA61UdS/2LQbiE4ts7ZrLdobiQkYJpGgnODClX0HY6UG9aqpnKp04JtlDhCvbcMi5uPbIE/OEOVz9/MbPxj0QSf45b12vLBmICPlkQw5R9jm6WnTsi7oUHGZO0KlVtK7+0CqzPhTFxven80Cav5TQV0odcF6GmlypNDxtAIxuHoM2PEQr+yq9e0/eOn3jqt+xfJEF6EGurePFF5NM/YC6y3Wz6ZA980oUR3BtXMdf8Ka7PtPjxZbD6i08X7OMWN1nmjHBJXgnUIPWK5qWHlqsNmiyDaWQeKS3N6sBo8R02pogmhJimXHVxg/v6cCO2k05/DgGOsQOReirM3DSL4h39RPKtKj+uVr7vx++RbkjYbFdGJ0jZnfK50OnoT+MlhPVO1beZJo5xC0FhS0aBZ9+BF+3PlMYp/zUCJY0uT6aFDPC8zJNorJB5MHsenlUzNey+9FLAnH/W8xn1n+6RwO0eGU9KqMTV1i3CcqtOqbFpe/u3o8wdg+hXY1iFBBFeXb+GbiLi0EyPlHi4VWypTFYewGR3Csu4F7XV+neJiGrwmOsMYgwHSx0Y1MycMAMF73M+Fi4HwY/vBWGYHprsUoatjf035AaOHkhMynaxHXkwBKkambuZykbs9qQD4U2X0xc3J76OyDfw9DqP5g74QaT2Ee4Pw9pYYNPN0lgpgtYSgXdwYbaX1ViDvJF29G2fSH8nni6HzuUvDzfz6ET0nK8k4IiHWmEwjOekZSuvlV7en/2H3l/heHI/P0Az1FfX9wK1LXE3SNSBEcgKGhh15K6NqUaA9U+vcSR/46oV/aluy6k2afdM6JIa0Ntf+GND6t696qLYfOLLGVWzn9rliek3szcvE5
 q2DCACo6
 f9wYEMIX5iSe0ObGECMYiAWU0H1PxoOa91ZOTdvrL3iB5FYmngp6ndGYG5cRKHdmQFoFDQYeQsz1JwnaFyHCBDYNv+tKPWJQvGsrI76TDYuhZflNJoDm3rWRjjArWr3qccIH9EkyYA4oMQXQ0Whg7Tiop4ieboS7x2pmIiNaKQpEJFHK2b75v7chjnkGInuc8zvx0mQ4SnJSzzPkviOf93Pl7ajgoxblvR3YQiP5hare613c4V753Z3BNr/hSzirHO/h1GzAOHcyM8YClJlDcYwgbBShT/+x/PPqSll1IqhrfDF83xc9Oqg4LywP8QQ/kGEGnHnxf3V5fLAtoTaeDfAQMytvI/ihm/QSfb0U4HoFucinutXKpPs1hb+/Yfa+/N2jjLdqb/WLTUCaGr+ZG+GzrZzuZ8JDj4jg8DndbxNaiwxAyH/WbQ/AMZHkUgEBMqKa31Z31n4DeRkXVMrJpelpDhkx3+dlVqOZg5h0j7O1LCHblNlqlGk+VPTKCiEwy/B6B9lD2b0VgvcWRBiE/ywFyFQANfgmv946gMwwDrTO/knQqGSD+s/80iaRgsxZsl+7GcPRosPlb0l6t5nq/W7kKcSVQAkCaEyFqR1+9t/N+0R/5cvl68JrOKuHxp7WiOYGisZ+Tcp8R3VhxT3BFbQrh8xuRG2z+iZk59S7fmTgEBu20GpYwVD/UgALlYzAgpEaURq+iTM7T/7heAogWIoFLwvJc9SRyku11
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Youngjun,

On Mon, Dec 21, 2026 at 11:14:52AM +0900, Youngjun Park wrote:
> Reviewed-by: Youngjun Park <youngjun.park@lge.com>

Thanks for the review and for double-checking the swapoff error path!

Wishing you a Merry Christmas and a Happy New Year!

Best,
Lian

