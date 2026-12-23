Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 698AE606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 00:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k4B7c/j8
Received: by kanga.kvack.org (Postfix)
	id 753CA6B00EF; Tue, 22 Dec 2026 19:26:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 704516B05B0; Tue, 22 Dec 2026 19:26:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F3026B05B2; Tue, 22 Dec 2026 19:26:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D64686B00EF
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 19:26:13 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 43B3A1C4EDC
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 00:26:13 +0000 (UTC)
X-FDA: 85573355826.13.E54E247
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	by imf21.hostedemail.com (Postfix) with ESMTP id 7050D1C0017
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 00:26:11 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="k4B7c/j8";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797985571;
	b=BSxIOv9MG3Yo+5krirZBlqyC0R8XKo7drTSNM2Ude02thNKvcUU+OYOcPy/cGfmrBD97Ii
	A0VBjqKA5LigY9Lp11rQWw3TuchknCTDzqFUeJyxo53164RbnOihAdGjMY8EUiOarTlgdr
	kSwvwzn87HFNgVgXTL0uby5X3WffxXk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797985571;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=j0e3dkuplRuNSVB75fUEgOIqUGiuiPv+cUb3auIVR7k=;
	b=iwSb/MQSV3+yt6M2ky5h44nC88hjAa4UhlPsFkhUpvBgGkc4D0VefQ42ewFlJi1ij6IomW
	RnlgD+WHA7B0pcgqUDmWjOoC6Si9ynkgSvL0hzJizbcYLXyY9P+9XZ09IKxGn234SBT0Qn
	YoA1mftzgLqYeIsGnZcovdTUVpN0Qbg=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="k4B7c/j8";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.132 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f4.google.com with SMTP id 956f58d0204a3-681e43fa1dbso534083d50.1
        for <linux-mm@kvack.org>; Tue, 22 Dec 2026 16:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797985570; x=1798590370; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j0e3dkuplRuNSVB75fUEgOIqUGiuiPv+cUb3auIVR7k=;
        b=k4B7c/j8c8N5sSRpiySkm5B5tB+lYLg+61lz6kNFGct5GU+Wd2/a56xtJfOXRUwycb
         v2fWfjUupvXbCQUCNc+9mtLXsarjrncLlqyRxtDk0yEydCBvSFxQ0vZ5eZ96413YXP/H
         PbIZacnnpi8qfXKhTwmXwqJc4iW/PtdZC1j2WPzQo7obig3WknaNSKbQmQ62t41J4gzm
         rBi0poP3GMVqN/Y5AzA/+1W8TfC50dhNXR3zTLfGBjoANG8VJ0+qhF6im30BlUfm7WVO
         KItO3xa4ozlEPWfLGrIWmwBkEGFstiiNSwWYF3mLkXEWEmtOzuHGnylGtWb2JrU2Ua++
         L3pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985570; x=1798590370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j0e3dkuplRuNSVB75fUEgOIqUGiuiPv+cUb3auIVR7k=;
        b=wYgDX4Fvqt+EvySLd7Cn8YsZPiGzpqtQMgJ7EX7njwJ7f10frt4LNpyO72uij3vQAT
         o2YbD3cqPO/5hDCgN2mtTHYKZhDzIsWx8D9X61anlAAOZybz2PPIoYVN9cY517Oq8xdH
         yap79vDisE/Y08reHG/mabaU0eORA1Kz4092QWvcoIGYOd0VsBlAbiGvhawNvmmYxKjm
         yqbidX5y5qlz7z48LJcHu9lhbaELM7pYWv2ymRFR2tCrDD3kQLd6w2/sbm4fU8RRDSE1
         Ns5ncH+tqZLQh5Bl1+2EJP5zAr9Lz84Q1wdAR1KANW91E6RskRFo1WZXcrL1sXqCLUR9
         vd0Q==
X-Forwarded-Encrypted: i=1; AL+hErH0ULknbjDnQ5OGqpMN1VzQ64Eu/kWKgbv+eAYkr5ScyzSGFlMEz0FOuGRePbLFRtyNIo/M8s8Klw==@kvack.org
X-Gm-Message-State: AB4q+uGZV5wXF41WnMMVBqaxr4ePSiy6G8L83d82Ql9mFHi0c1poQpRk
	OuqX4EUEo2djiN15U/RxWZow9Xokz6BSeWnEWf4CRs5ctf5vT6W+Mzw=
X-Gm-Gg: AZFdTZct8wTYMUgDx1j3D3FiqK1g+s89iMXNOZCK35x8uHYnQBlpJkV+ktHtjZWQna3
	X+iOatAvFlII+V3ZVn02hI83J3Ci7qy9Klf3OyxoULFSgknOqm45T27gHekJ79i/0WbkfZXBPIa
	FWtm+hdG3dwSEPyKGcTIsJBLY0eWEnS049zaA3jIsSczGhfr1Hqgd1VnJyWJiRrJaTipxW6T5L6
	IPSmlwIwa3DuKWgQKylKf130NFyiyUPf86ea+UThdPCTsdt0VxH+c/VaI3ujXYGhUj5e6bCvYI5
	tghbh+SCF4N62qYvP3IbHhs2w5CMgiDdnHf706uRb/A45lYJxJiEm3S8lK2rnJZ/FXTVTWJ4niv
	iDRu+MqkdJgxgVYzeyx15boceFtUKBsAuO078VK4r+FSVCXMYq2RcmfeA0iYHIWgwR9P/sulITb
	t0hMW6IV+1bxaRoa7e+IZS74Q/qNY3atkZewjxXYl55W8YulnnuRlGnsge4L5t0pZvI2/c8xzo9
	7k/e+RNbS3bJDJkw3xaF+/UOv0jpDhwPfzT2lnsao4Mz/OOMCfqbE6k9k1vcC7GGCfZ4iqhEgXB
	IN5fSLXzA+ItZ9mUBgpLyQuMP8y4pNlJ21s4BRoSEKl8fqjcA9MA+uU63F/5J+0tNJnc56cCzZ1
	QAzu5b9XpsABUGnOGyQ==
X-Received: by 2002:a05:690c:800e:20b0:8b5:7f53:4beb with SMTP id 00721157ae682-8b91931426cmr8515477b3.34.1797985570461;
        Tue, 22 Dec 2026 16:26:10 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:f035:d760:a593:1c71])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2eb2838sm55297667b3.23.2026.12.22.16.26.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 16:26:09 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Ravi Jonnalagadda <ravis.opensrc@gmail.com>,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 0/2] mm/damon: factor report queue helpers and tests
Date: Tue, 22 Dec 2026 16:26:07 -0800
Message-ID: <20261223002607.99164-1-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220220459.111681-1-sj@kernel.org>
References: <20261220193713.65239-1-ravis.opensrc@gmail.com> <20261220220459.111681-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: fsr1pj6y5zdikn4cjh3magszit9197tb
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7050D1C0017
X-HE-Tag: 1797985571-852828
X-HE-Meta: U2FsdGVkX18mcwGLODQ9kiyEhljR4HOKW7d13/SeX6z7Z+ZQInQpFc/gKOk+ghYneE8vP424ZhvnSSuA31PMDWvpIao+8qAicOTGZKG5hWj2xyXNDuzt4UTUeNQ9HJkslNNb0UYpWlKc55IZY/5aQml5lXW6TxlRt8QjSMBKm4iwwtm9fVK1v6U0MKu+Iq5VT5lb+q+7Kd0C1Na/NaJTfJHquuFduS/0xBx381WzJMzNFzEabIuOMPz++zvkIf8ofQatk6uc8juSz60MLG7giL65ffI4bP3czp7Vz42YNg9Z4EhR8k0nnNjUt6a5Ur7bCYZro0Ln2hFkHg7RdBCMcDXH6rzU1HQj2WiUv0jHRgCUovFXrrBJzPKyiZ5ZmCAdK6TtACt8W3gJnzf1lsUgCYudK68oZM7bNaA0/wFbq9CMH97OOUyDCudrSPnBwQxaXhVZpeA1nctLtZ+bwLH9NycrGrcBDNEidt9nW0nAmp4vO2ac6F8ZCkOYjadWqzaiXqqYb96rElWlVbyk/zn8KdfzAcvBOA4Un5puPFYg0UURPpfu2SK0Oriph+3ZNlKbk+3tAr9g7+ZmYl1SqB+difNRDf3qyeNMFkVbNRanHxreJ4q9NbHnsZEatDY2oy/yJXQt5x+qpsjV0CG4xPJzxkLC0OyRlGxPVOoCK7UboCMQzZT2M3F3IVyVUwle4UNBnSET4dDO3Vebaw8YGlcBAebZxpqKRjRWdrhqQ1WG+B6Q8fICG35aB1KUx8HoUbucqY4OF595XOgOQKmrbbku8n0MgygyonC3aMWDnKC9yEDsuti/2oyWneFnPujU3/E4OMbhsD6bfk/77mMRO5oiRUPhpX2tQnEp6vGBkygnFqvQi7t4YGI4/QIhzruXTzPKNlFAFJUbQLYrp0Pcr0G+UUZTjEVZw1TAvS9L06hl1/5lTIpv2Pw7q8PqDmkUsAWN/awm9RJXUgBBXZg7+PA
 0JSOh26C
 jGwS1+PuZ5Z6xI4YzQKXU0JYUyd7ND9cFMH2wHVoWp++OcTBVhi5/KiBi6l/2Xyf26kc9UoD4PRVWLwQF6WkpHESqdM6awc8fmgqNN85+fToovECnRVH2244II4cST0GRqyF+NftnCl5wJikbQvpL0yRz6X7xN5vexxY3g0UUU0XeUE1/va6amfsl9d4q6bgmEAGxU/QXspT+zgZdxvYfDzgXgmRqEWkgIHdpb4FcaQ6DJoRLx0m0jEbTXUT+UZqlrQlHEVjuPCXd3wVRKHemuVxNuTDRNYwI0lULo4HHm+yLCBHZwK+MyjY9xYIi8kO7PqR5mmZnOR1l3OOYwoN0PQrK/EQzyLXHvs/PxHy0/xbVzaT88uqNWPLw7vUR7jwcMPVDl82dUOCeKghtW5/EFW2aWjALB6E6wGDUwLhutKg/QQ4WWb3QwuLmIncpjMEJpAZw4/mnncLn2XFmcb0Xv0obKyJ93kV8obpt0S3iNPvSamSJLx7MDXxtzu/O5IKr5Xq9q7DoUtNPO61oIK4x22t3MN2E4bTwnO/0G+ebW0E1Q19vVLuuQ3LVpd99sk07Vpl9ZWnZ9iSedxSt1dQa6xAHpvP/3wpRdDjVRdQpZOY7zJIfO9+Gs3n6LKOshL5PpuSp6XOHeRTwxpCrHsHVrlXZArtOIyD8ByxnB4wurv67CDSdX0ELAVQ/AL5TuNPxtf8RqktN3Eqnu9qaPMlAgULjp086n6EQe6qT9vrQBqw8+FcKW1B6geSVcFZZL9H/GkNH3KphjU6rGCY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026, SJ Park <sj@kernel.org> wrote:

> From the next time, please don't bump version number based on something that
> not posted.  Also don't mention unposted things at all.
>
> From the next time, please do following, too.
>
> - Post a new version as a new thread, instead of a reply to the previous
>   version thread.
> - Add full changelog for whole versions.

Thanks, SJ. Sorry for the versioning and threading mistakes. I'll
follow the posting process you outlined and verify both patches on
mm-new before reposting.

Best,
Ravi

