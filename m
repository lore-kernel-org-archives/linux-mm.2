Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 71FBC606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Pow/cdXH
Received: by kanga.kvack.org (Postfix)
	id 89FEA6B05B1; Tue,  1 Dec 2026 04:12:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 850A66B05B2; Tue,  1 Dec 2026 04:12:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 73E556B05B3; Tue,  1 Dec 2026 04:12:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 578586B05B1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:12:51 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D69FCA02D8
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:12:50 +0000 (UTC)
X-FDA: 85494849300.08.433DB36
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	by imf22.hostedemail.com (Postfix) with ESMTP id C5696C0008
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:12:48 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b="Pow/cdXH";
	spf=pass (imf22.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796116369;
	b=SrJxuUUBkBHqK6WStEkgfDLsf0G5qxo92Xh4MtgmSpKePNWkkSHIt/c886Tt5yN+FJhl5E
	79bAW+bjhRZ5u0gh/yMNHw015rxcKwqxN/ktPgS3K4D5kSSRoYmQAMwOAM1BwHw6Bs9HL+
	aMbs/ZHm4uulUYU91NP1kX0q5GsUf9M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796116369;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=DOz5vIsjAmLWzkD9LbmUPrfk7S5AQGUUhXVu3/VTMwk=;
	b=u/xIIsmLYGNGdrwaeoKBF3lGiEvrs6e2xnhG/VNFo34hzGr2uxVYvGpU2ly8rsYkGXjUWX
	30trsL64TbghJbQ9QU2+yfRuVv5pHzqgRmptjt7dkKq6gMDhUM3x5SJT+R3gu6RGVy8nfj
	WR9PjOXui0rMi1ZZL3PSoxrjTD7No+E=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=suse.com header.s=google header.b="Pow/cdXH";
	spf=pass (imf22.hostedemail.com: domain of mhocko@suse.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=mhocko@suse.com;
	dmarc=pass (policy=quarantine) header.from=suse.com
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so84838525e9.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 01:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796116367; x=1796721167; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DOz5vIsjAmLWzkD9LbmUPrfk7S5AQGUUhXVu3/VTMwk=;
        b=Pow/cdXHqEUSBnb5f5TXPgdPRqtIXRCiiGVf1uQKoVkUPjDUwQMvQp9ie0vXFFn9Gp
         lJbALAYUocFF+7Ra0sg//wDuHxouqhQUAb7tisfOdNACwl0zLQZLyp27xRexQupRN102
         G2Jos7KQ4w3aWh4p9kosfaOG3xzOyyAFzlzFwpimUgBGF7VQWw6MgWC4h596WKvm6OnA
         7OZKd3zMDDf56glzsIBHO50+gXGqxZ3lFbXm4umQPxweHLlXElLvxNB8x6TaO6zvznxZ
         WqR13pESeIHHDDGUOxLaR088Izo08K3be2RjcbI03GcWo7OFEn2EkciDHuwPnP4qy8CM
         dI/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116367; x=1796721167;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DOz5vIsjAmLWzkD9LbmUPrfk7S5AQGUUhXVu3/VTMwk=;
        b=p5XEUc0p/fMkOWc1GSiVLpkA9svS6fejUgq6Ct4w2KlitOhKcckpD6YYambzE94XvU
         ZyxGctchYS3iM2oAOr+6tiWKYsof6ZCH23YA2M3khj31nA98TGgJoEJe7LdQI4nEUVhh
         HOzhZ/A4LEHbcYAlziWznCBlndHtrZNGyYI8nOt9k9hfaYC4vpzrncsvab8snbINZlaV
         8j4ps30kItSVDOSTYx+2sVDU/Q2sFuXG+wZsIYzS8/6O5OCDybI6FbeNlYMwpwatinFu
         lISB6B2womVwtoS5aeKrsKu1BKRN5uARAFFwpPvJnpWyultOVVsfGj8I5C+QUbB2JXcQ
         Dhtw==
X-Forwarded-Encrypted: i=1; AL+hErEmoxpihHAk3j2JbOTDVjR1W/xHjI6fBjpG/AzC1XrH6Pb31ZF2N3OHnhylQgzz+V2//v72LbCEOg==@kvack.org
X-Gm-Message-State: APuU4Z9ZKXn0qcArAa7NLjt1wJyt8TPpgTsYWEEjMs928XWbJzZ9N8lh
	kv+ycUauvxjrHGvFIAo5fLsVzGp2y4d2PEq+8E1CHvKYdaiWqgFTWIIjm+DBMm9B5cs=
X-Gm-Gg: AZFdTZc3YysmGsExeVbATmB+f8he4uHbivMGZZlq//nRtMJluKTXCQ/m13UT/g2pvAb
	eXe9Dc5QLLq+4xGm2NyfolAtt6EXXuGkSxQOoU5CG6gY0N+Nt3HG2RBJAyzPsYvIOAtHLYbOO0W
	VoEvsX+SC4RDDbJ8415zIWMFX0TWQz3I4H6W230a+AnVTX1tAnuLHnGQBieKZvc8UYCMuPkck5J
	F5sjRYdat6ne6er+Dk1rUEbyeV06kvqMDmwS/WKG4lMIv4k3GUzoUWWUXOWZMfhWs8lWs58BnSa
	NtzKpGjaw50DyrlF87/6U6/8cpg95aOvkmQ+/5TUkDlfHt2YEfO8i7HKXF67Akt1El8MZaoRFhv
	Fd6/Vez8ivQbWspEDeCOpYE7faFlYo6+ignLb7rIxjifcVt+ZPBP9Ad+y2+bRJ8tJ1ekN9FTlAq
	n3PpRwZ+XZsKyWgN+hy0oZgAliMMNVUyakhU8QsEF/dfOsC70VVTqZgftHFJnrvIMr0a1R+B1je
	xXlhZt7QAWzaZ4DjVgIBmUCCIu3JHx56uSnOPfFr8x1gdXi3ZsuDjn3kDujSmKjlqvuGfGEOPpi
	iJIwsT6EI/73VSlMIWu0C2Qf5MTEpesgPtNk4EKrVWMF+sCpbQY2u9lSbQpE
X-Received: by 2002:a05:600c:37c9:b0:4a4:4d57:8487 with SMTP id 5b1f17b1804b1-4bb887fe7f7mr620838955e9.5.1796116367106;
        Tue, 01 Dec 2026 01:12:47 -0800 (PST)
Received: from localhost (109-81-21-11.rct.o2.cz. [109.81.21.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1110186025e9.3.2026.12.01.01.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:12:46 -0800 (PST)
Date: Tue, 1 Dec 2026 10:12:45 +0100
From: Michal Hocko <mhocko@suse.com>
To: Qi Zheng <qi.zheng@linux.dev>
Cc: muchun.song@linux.dev, osalvador@suse.de, david@kernel.org,
	akpm@linux-foundation.org, azpijr@gmail.com, lance.yang@linux.dev,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	Qi Zheng <zhengqi.arch@bytedance.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/4] mm: gup: allow long-term pins of CMA-allocated
 HugeTLB folios
Message-ID: <aw6PjVj1Z78xpqnF@tiehlicka>
References: <cover.1793850539.git.zhengqi.arch@bytedance.com>
 <818fb0b4bbb234e4a2bd0552d61634f1a8431616.1793850539.git.zhengqi.arch@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <818fb0b4bbb234e4a2bd0552d61634f1a8431616.1793850539.git.zhengqi.arch@bytedance.com>
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: C5696C0008
X-Rspam-User:
X-Stat-Signature: 3jk745eosmekfc181iu65ixnnxtxrord
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796116368-388700
X-HE-Meta: U2FsdGVkX1/3IlGEmn8cWnaMlnnkuMoUpJOQWp0KZECHQjOydzWijbu1GrL8jYT90Lvd14i08sEN5J0V/Zj2smqpuvuurkqTQeMfOhdek9SEneNawuZRsDkWl29DvMOKbsC5tvx2PG8F4du2Y9ks+Rm+cOFhtOHpKBV4OK+z3zZ82K5T9l3DbKH1gS43MiJjyxRXBmi+hckDllnKg5yFpgFHCgmifB0dz73mQRzl+Mqi98xo0Gh8iFtNyhxx/IdFdZLQCWfBiChbFwAjugsOmrcAPcb9TODgGwUstZZqYFajb1e6VZYsKOjLesgy20wnwPc4TuWLQmwBVIhoeFtUwWEXCob/nke59RZiuJbEmwiUMFy9Ii/clVzoTJ/xsVCPueGV1sesN7ibDFYU6bjh2qDwK5N26T0uOSFRqar5j47nHvBP09PLyR9EoYl+dB4SK9pJmFVsTfrD3xb8u9kcJLFJryEOR8gHrdwkok9fm+XGQJeQDn3pBYKagzb0tmS5kk6K9GUhcHGnx6d125E9b9/93zyF9DzRCkMpIh1yi6FWj02BR1WdygE/5aXcZddqkjyw0gyS5Sm1RV0EUerzKkQzWWNtJ/C9yVvl9hWvDIMe4y1FOCeuNhjfBLnSHS4eCW2e35CFPLmNIOTSRWY6qdvqWGVi/z0m2aN4YULbsHo42fLlyeKzB30XiUvTNamwz4vssNxXzUV64zMStI/4OVFgy0nVzOm7UoyoIbDyaDD5Jf0axoRG6nVHBDpLHb0RzCjx6ficeC8C535prHo1oo4CSQyODpeodJ8XwW5TEH2Xu9F7Oz/ECSgPrMjO3LAFIXdhEiFRdBmmaVK3WweFOCg1h1cx24Ubnq8hLSWVecs/kISEbQCK0ewJb5T3tUDSavwzLwpKU8KN2f8TdXieyAG/tCfOqauASB5nmpMvmvsqF3EGssw7r1U3czLOIxLqbxaRa6z/G/n5ncBKzar
 s0LkQoF+
 +WGmxqk4+z1NibMRqpPRSsBPsK+CWgeE4a4sF74D8ry1OzlehYhr6BUTNXaXwEBW7mGB3Y1R4XvrcY7P0vjb4mu1N8QizeFYY6670liNsCf62A4aGdnILxiK3G7h/xS8NZ9ZcYoa/fkVkGMv6PqAeLWAmaVyK4CxnTlwhEoOXz/HjfGU7g5o9g/cpPUOf6odSe3xAiZl/RlBhOJcGfCmURm+TiBxQormCaYLfS8n5dZg8xVpCnXHLY69CCtMjGxJXI58Rrq4TcgvBhLTsdk3KapXIsqS8zwt5JmftMuAV44rfOJRqp+DBg7XdDJTJZagi17Tsz9thB8Ix86Z0wYlTgl75WGH6wvneNnhIjyneI7tSU68xNSWzjeJCmHGi3spS/dfiGXp2UIUVgSQ9aJPKBxGY0u1D36vf6B+NAQmWu+NYqSLlWymHPTRYoXOIVoedI7d59zeKHXXIrU4v73cFUE5uls2eXtAgLJuWg0oOQkOMDlLP0pRftFH2psGoKH+6vbZGsJ+BZ5+aYDKMlDy249oyNDkwdTlXn5sIohP0X8NXuOxBU3igAkVZaqfPl/Iplitzzxu0mqTdW3OzaP9rgOZZBq0OHrEJ1KeA
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 05-11-26 12:07:44, Qi Zheng wrote:
> From: Qi Zheng <zhengqi.arch@bytedance.com>
> 
> Long-term pinning treats explicitly CMA-allocated HugeTLB folios as
> unpinnable, causing unnecessary migration or pinning failures.
> 
> These folios already own their CMA bitmap ranges, and memory blocks
> overlapping CMA areas cannot be offlined. Allow HugeTLB folios with
> HPG_cma to be pinned directly, including in ZONE_MOVABLE.

Sorry to chime in this late but I just learned about this change
recently. I have to say I am quite surprised that long term pins
failed on their own cmas. Is there any actual usecase to require those
to work out there?

I have no objections to the patch but I want to learn about why nobody
cared until just now.
-- 
Michal Hocko
SUSE Labs

