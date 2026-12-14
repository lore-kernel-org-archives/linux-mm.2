Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2BB1606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 02:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8J+xZE1
Received: by kanga.kvack.org (Postfix)
	id E682A6B05B7; Sun, 13 Dec 2026 21:24:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E3EEF6B05BE; Sun, 13 Dec 2026 21:24:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D2F5C6B05BF; Sun, 13 Dec 2026 21:24:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B679A6B05B7
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:24:37 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 48D5980238
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:24:37 +0000 (UTC)
X-FDA: 85540994994.27.266DA77
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	by imf14.hostedemail.com (Postfix) with ESMTP id 62C4C100012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 02:24:35 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=i8J+xZE1;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.215.181 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797215075;
	b=7WmiiR2LeScVqqKAEfVIv2IR5Xn1ybJsR0aCYAT1WEleBWJYpIRkhXXvlcP6f8PUMs4DkL
	4YkG985sArQYlLMbJHTNjSqCdnNyIH4LN8coPxpeZN6RL0SA7ilmmFF5jb+RPoOQKYUo56
	eP5wM7XGDmuP68U0bPQL74lQ+9iygQs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797215075;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e96Ri2UPKE4530F2mI43T/bXX6ckv940baKy/RBubDo=;
	b=Nful7oRkTFNBNoLzdj8Rj/sScE08HWl8gSWJMhTYRQ3xoxQNHv1yU8DXiP2rtsXLax1Ob9
	1zJOEOL3Nsj2EWqDTZuOXEWU4ty3QFhW55bj599COryc9l16Mrp4JwvtTGnK/n4TwCXZk7
	kmApgntY/pfpO/8yS9yjlw99To17ICE=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=i8J+xZE1;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf14.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.215.181 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce13249fff8so1013378a12.0
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797215074; x=1797819874; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e96Ri2UPKE4530F2mI43T/bXX6ckv940baKy/RBubDo=;
        b=i8J+xZE17SLN5+r00hJkPtNoaTdtIvJ+/wJq6PluTgJAr9myDGxpCTTqB9ir7eJ+KI
         0hC3s5H5Li9dwEfjwYz9lFJgDSCHS1pnuTI6HdTPBR7R2Sode6rRAQzDv51tb5ThPE79
         os1PLflvidAMHNWdqBi/OZL/3+gjjJutMBX7MilDp8TdtPIOBvgaUSSPvL2AKkhqWezz
         CToKnvF5DLuIEBvSeCIOJwNjGVexi3s+nKmj3TVGtt34KUeyhBw+m3bYIWhs0KfKQLd+
         xsxfR37Pj7q0Ayt0pp63H3YGjUril3297WSG4kd9K7pep1XBwJSjIV4khq4InBe7KZB7
         5NJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215074; x=1797819874;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e96Ri2UPKE4530F2mI43T/bXX6ckv940baKy/RBubDo=;
        b=bq3zD6o/YB32ihw8iQeOrRQ/c3hRHIEUARgQOVwZn/f0dtPhsXeomarKQJUeaKaNT/
         dgdcF1pTEnKhZw9wrbr/CVbagXTkaIPXEm+sFdIRht0Ky8qH2AU3OfrE9bjsZJ2JbtHl
         vEojnJo/BfRscAdFYbVz6dQPv40FWFER2eueOqr9AC9fm0fO+oWmCl4fPUa0hQck9ugU
         1kjlfUMk7HApqrGjsMy+gljOyedxEcbjkG6rC48vdBhRCekujQboAl/v9wufFxi2a97H
         Qx9bBuEF4m/I4HOl+op+qdL0eTTwYaCVfD/VSP+vQ/H+M5FKp5ow/5PD6e8Wr6/Emlnf
         YPRQ==
X-Forwarded-Encrypted: i=1; AL+hErHW75ZolrLPAZ9pIze9G195VF8MVA/IXdRkGRTfNv/t8NW9QEZYJxLbnVCK1yQGo9eLjcMAfDtYqA==@kvack.org
X-Gm-Message-State: APuU4Z/Xt+RAzid4V69f/+kwnRVlMExMJWUzJFr/S6uC6DZiZzEbLhBf
	m3RLn4fmzUMtYRgegslG1YtuadM+MSEyGQCbGQP57IxrEdVlbyDfTyTo
X-Gm-Gg: AZFdTZepGIxL+jAq7YQ7AZYFv3bXk72VqPSLsWGUleGVPu+GguNbv1cPxUYQIUALOhS
	NSOjIFImWyq09QvszYRKvnbmNIXZlSBOh1QXnvK3YcsObDfdZnI8i+Bif6R4a1GNYl4uQ1z1rd2
	1XjnTGPp95eI7+fYW6qDAAEaiqvUpwdVEEcDMB4RMwlbhv8IM9noNsC97t/MhM6KOJhF+3HhiEU
	YZID3U+vfphQ5St2h37cWhIDBujzL3Ej+MQy9bR9XaLk6+cbhdkfHzBfSKjOpv/tXKN3fp9HmhZ
	uuB8b5r7NwA3sSeHyDgowEvVmEMsDwmSzTCmqXVYaQokBi3QSG5k4wJmdZuFIieRB+IrYbEUdwZ
	UbHNO0JkDyP05tfTSRHBge42ellgr2BSqMX4hrNj2pVnpgQrEp9O/JVaPKUKl2Hn8z/BD4Gf7C+
	Sd9wzRbqGxVNPyBfod2jY1oifx2ZuDtIHgw9WhQitNTKTosZ7/LiDE+OnGlgLCXagg3CLQUIH9F
	NAbMmXAndPh1Tt5ZkvW/pt2HmWHsTCR5NPwyhuuGII3J5vQPL/knoUgtG2NmOKJXveeFx5i+o9C
	ivPyshStizYwccIhNhBvTwgO0+/SnONwv2d2xHVkBnHM7Mec1AlrP7PVZdf38St70jidrGZ/k91
	oZ+Wx7A==
X-Received: by 2002:a05:6a20:2d06:b0:3e2:d2d5:68c5 with SMTP id adf61e73a8af0-422b7411ee0mr3399338637.49.1797215074021;
        Sun, 13 Dec 2026 18:24:34 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.8])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1e0a5bedesm480234a12.14.2026.12.13.18.24.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 18:24:33 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Aveline Noir <jm5905938@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Barry Song <baohua@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Brian Geffon <bgeffon@google.com>,
	damon@lists.linux.dev,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
	Kairui Song <kasong@tencent.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Qi Zheng <qi.zheng@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Kairui Song <ryncsn@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	Shakeel Butt <shakeel.butt@linux.dev>,
	SJ Park <sj@kernel.org>,
	Steven Barrett <steven@liquorix.net>,
	Suleiman Souhlal <suleiman@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Yu Zhao <yuzhao@google.com>
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio accesses
Date: Mon, 14 Dec 2026 10:24:20 +0800
Message-ID: <20261214022419.38109-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <179718255268.388778.6537896078957883212.b4-reply@b4>
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com> <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org> <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com> <20261212092649.40485-2-lianux.mm@gmail.com> <179718255268.388778.6537896078957883212.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: rprx9rss9bwnj1bqg6t7c45rfh56a56w
X-Rspamd-Queue-Id: 62C4C100012
X-HE-Tag: 1797215075-764812
X-HE-Meta: U2FsdGVkX1+EtGzX9aEFA4nNUGmyepjb16o8BRGdHCuceJblbw7lVH4zLfFsKm1KJL6eT/pcRzKP/UssH2L5AQFzZ07I+PFCrAIC82/ycjwEW95dc5DwtxGm8nIPOJtGW4RFn87aLm1BurlK97D1PhAyv/4CFjkVw2zizBY16TvpepIkfGv/mU06Ce5zrkPq8w+BQbrPoyxbmEtl5nH7lQuqTINkGJ9HCeQy3oMlcD2sNzn72gfFQSf9y2qBAr1RfMNh+A0WldRDKo3jpIBLHvL1I6PFC1J39GvHPs0jQI4TLOMI+jLsMInfccFPGAnS63ROn69mINR6bqNFKbFrNFN5ZtCcaNWAAgtdWTkCahFyXjI6XMx1R84A38BtN3Y3K3ZxPlR+JHFcZ0SSDldxpV8wsgQaCGHMwjOGaZ/dLFW+fl2pMz3e6dBpWgHwZDhDOeQy72P3MzotM7JKwklALJWw1rqebxRzR+BUMNRCwa5rMQQHdw35TbZAqdKzf+Hzd1JLFiUXa6j+lPn4pp+bI/m8+CC+pSSfdEVaeXg9PM0O9vobuZ6NnrohJgHTcd4pmJAF2O8tbpW7Oxo6RCMUsk0NVj6B5NPLFsWceO+zAZwsvmD9jZ6LWQ51qOrA1LzRVs9+GQls71EfBWh1nQC4pBUnzhugjD2pdv0uAop18YIRGip+WUwzU+trSQVEgMNnePZaB0Y9qqPjscxXjR388h4DwBvJ9S5RnVFALrXMxUwNJZnx9c0AOg+t61M3fg4qhRCOdoLxRettAqwhcABEQAz7MeDe9GHJAkfZKb6AN7u/oH+2m7RcdD0lEcqs+iXgWPYsOZrV1Oou2v/8mD1kYg84e1KgsF0R1guO3JWgmfVHtnc07XZ7W8FX8nu9BSYDFOsZQ5sXrvJyBRpjcfxcSCcxIjnnQoGCmuSECxDnlKvaqPIeSPS2kyNc0or4yN6R7zuglCM94/SYYnXaFU2
 apxfvsg0
 isWpPN6Em4AVhz+iwWp/H1B5WSCsG1uwGy+Vc2rs0ACT8fGHVDnukXnsPSs7jZ/iRhC9Y87GyDaErNeVf27ZXNgxpqANuJdH2C20anIrfLHx2E5YccwpWaUjN7tOgA1uHpJU2EFuhe3IBOKWiauevrJXbPy9OfAimA+ddoAOWT7eYEBZPSoM3E/utmbq/U8ofR6cU+BO1YdSuAwFfFax5IuJN+ZRcHe9sg4HSyaKDBFW9sSU+NKWDmx1xjFWWuKUScGTYP+V57DsUGfYJ3dAA23J734Ttrsg6/q0YIvSmU5Mxi9/APRQdVoVGD8Yaieiqrp6Gw4j+o2gE3CrnvLivOj+c3HsA+2J+ji5zi2a3UzWII7M8q3qsRVlcZKi2mT8nejCLvftWz3Hw68ZPkMnOcAaFRxYYmotad4kjmUrLct0n53yQWeTTX1J7UGt0uGFZPwITUf66g3IPWa7kqW5/HUGobR2Vy9UTYEiyRkLjrw4yBUKda+rWUyBeg4FWGOHb+5SWTj2eocxAL0MME+pTPGQfui2YN/wPoFQfCHqApEPqgy+7FHb98Eck4Cd/3wLPKzOgSnGnJYNmciugzTM7wEU90N57Gnor/oB4mSvTIa0NPjBY9wd/+RlqnZCtwQDf3QaXL8nqsIwo/vZQBkA0YeESQ0q6se4f5sJw
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aveline,

On Mon, 14 Dec 2026 04:22:32 +1100, Aveline Noir wrote:
> If that sounds right, I'd do it as a v2 of my patch with your
> Suggested-by. Or we could make it a two-patch series if you'd rather
> send the walker part yourself.

Either way works for me. Feel free to include the walker changes in
your v2, or I can send that part separately if you prefer.

I also have plenty of resources for testing. If there's anything
you'd like me to run, just let me know anytime.

Thanks,
Lian

