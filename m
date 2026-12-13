Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4C6D5606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 00:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIu2P8b6
Received: by kanga.kvack.org (Postfix)
	id 5D34B6B05B1; Sat, 12 Dec 2026 19:36:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5AA656B05B2; Sat, 12 Dec 2026 19:36:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4723E6B05B3; Sat, 12 Dec 2026 19:36:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B74F66B05B1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 19:36:41 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B5A8FC0BE2
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:36:39 +0000 (UTC)
X-FDA: 85537094118.24.B1D8FEF
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	by imf25.hostedemail.com (Postfix) with ESMTP id D4F1AA0010
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:36:37 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jIu2P8b6;
	spf=pass (imf25.hostedemail.com: domain of dingf3ng@gmail.com designates 209.85.214.171 as permitted sender) smtp.mailfrom=dingf3ng@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797122198;
	b=VS1PEhwacCQg8NyakgRVWKggKb4Wpbk7oLxFprv/N7hhDWVUg8ulUaqvHqGDDKid6WSmbO
	3gaZKnw9dJ6gODEe+JUiytIQ7y4mqfym64J6jEuHRh8PSBSkKV9eq//DYIOUHYNErYgGAN
	8sRuzO6kJafVbUH0iLuF8HnEjHlc7U0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797122198;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
	b=7PYNpG+0B5HOW8/dKWeRsa63Azid9YS4kUtuxecEq6jBz8zrlxcmEJKRXJnoRnUMypzqDH
	BrOWQaOh0s0uQpeN+V4JcMEABPnWXtdn4i61ncV7xVIlH9f6RFZogyUL7nHkfQlZedNzOc
	OfMnE84UAcn/+nb1IgDvKsRTvzPrPNY=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=jIu2P8b6;
	spf=pass (imf25.hostedemail.com: domain of dingf3ng@gmail.com designates 209.85.214.171 as permitted sender) smtp.mailfrom=dingf3ng@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04e3bf46dso18134145ad.2
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 16:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797122196; x=1797726996; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=jIu2P8b6kmJWYe5Eapv8Jz+dipQPrfcppX0ccBFJof8yupgjFh6hF8beYv9HEnbILt
         zAHs0apR0detCoaaN0SRsciSE8AKdU3jhPuNRDSSgRK1sdu74zeB3d1sTdZlNbkzoMnJ
         ng1eY+8SCRY0UmJi2b6PCE7kKaZNGtJHZCY/5dEe+UW2PCa8wiWkox+3lXtAj422pxT3
         SNw47FTAHQ+UZt27iB0Q4TruNBdmWrbJLYzWBlM2VtJSNr36DK2hQjHP11COp/Fs4sRz
         dvrZ2HJLYcYn7sveiI4PeVkv+3HF0DkCZ5RdeVQ6UosMDx7M9/flZdCTtZ5BiOEVKrSP
         68tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797122196; x=1797726996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=a1mXhhL9O8E1p9vTQtTsx4VLY9zv1MZ7NFjwHscvf/jXDUF3Tu4Cm4Mz+s7ku4vRLg
         df7+FDIcx9zvVz8DUr45Ja+jbWq5MljJhfxuku24tNHohdC33W2pWQ9tUxtluAgJd7mh
         6X95raULk31kKK3vAhRDbBAWHK9/iCN35u1i+FbXHV9Emsb9XLh1sA2ZDecWVKhdpri/
         e/1CdVHB7AiiDn73a3LvOxRbdYBowB8xhUj87Cdac65fv+l+6B2TXBcu0ab1L5hVVMs1
         MEBnEPPch+ljBhqblDLzzXoCJFWovMjzWJsRQpbCU9ak0XEg7FB0zgdh5Kdnd0R0q47N
         ZdRA==
X-Forwarded-Encrypted: i=1; AL+hErHBeycc/N2Jgo3fYcgkQvWxM7/PrQFLEWI/sQBtow71SyKuQXyseaDQ3V2C+ESlO6UL2ifKyBK9iQ==@kvack.org
X-Gm-Message-State: AB4q+uGD/uXLqXY1a85ngMTVSqad8u9AREyGjsf92fockV1tGUxfSNxx
	8E4K5r7TSulC9iG1RBpvVr4dOGHhK9qPfA1w48uIkxpkkSgPAyuEaOG0
X-Gm-Gg: AZFdTZd1q4fTXt9+i64eORTAzb+k8Sdhbz4dlq9cx7zqHjMJ/pWAulLBXe3vcy8y7dy
	Nj1oTp7L6uOibnP0StuamY9E9Tx17tfNZEXouo/oF4C3h7gnHeQGn6Jbi2TyHZfjORJddCMXuNH
	5qdRactEIvIXIrT8sbKjTxpgS5t/h8XrpHukB+6hAvENOyfsm/OvbPmBDMM6vAEz86IoDlgS68E
	PMgvAsLhiCHGmNb2tT0ALBLUxQ7Z7KmztgyPpTbPsNNkZUXldERPnOpwR3fC70er9HHczvfXLr1
	S2R0hTjGx0Gzgtrz30v1wyBpf62WGJHfZP3Gxk5Yl+Y7/FRzEBimeGnChTZHVUjYrTUPoE+OAde
	7DjdnCW43FiIbRf1lVwieNYB6CKQyM1QctLrkW2lHkzjEY0jNc6lLWdWjZzknsxqF94g2S9W3bx
	GsTbMWSUG5fbiekpMGtKC2+rc3oc3VVGE1mCzAMynCaUoWYM9ZCokqfjV3jFMrjTTAJfMy9wi8e
	HeVkaa1TkmRGHxYwnLHI7l1/cFNhWbh3KwOh5hdmvcNBAlDQj1zNq7oztaZ8ci8+QL1l/ih6A1R
	kuAbCAbRihxZp6vwerwR3CrCEGG/LfOf2EXQBYeonG65fCyzi/o=
X-Received: by 2002:a17:902:d548:b0:2f4:9703:a118 with SMTP id d9443c01a7336-2f4a93e8df3mr16571885ad.18.1797122196483;
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c04dsm9360165ad.62.2026.12.12.16.36.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: linux-fsdevel@vger.kernel.org,
	NeilBrown <neil@brown.name>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Matthew Wilcox <willy@infradead.org>,
	Jens Axboe <axboe@kernel.dk>,
	Benjamin LaHaise <bcrl@kvack.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	Tyler Hicks <code@tyhicks.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Jan Harkes <jaharkes@cs.cmu.edu>,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-nfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	ecryptfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	codalist@coda.cs.cmu.edu,
	linux-block@vger.kernel.org,
	io-uring@vger.kernel.org,
	linux-aio@kvack.org,
	linux-mm@kvack.org,
	nvdimm@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-ext4@vger.kernel.org
Subject: Re: [RFC PATCH] fs: report writeback errors to fsync after a synchronous write
Date: Sun, 13 Dec 2026 08:36:11 +0800
Message-ID: <20261213003611.85837-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
References: <20261212150819.32498-1-dingf3ng@gmail.com> <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D4F1AA0010
X-Rspam-User:
X-Stat-Signature: 7dcqax3pkqqaarc4nmxudwkswiis1rou
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797122197-783071
X-HE-Meta: U2FsdGVkX1/6scW7uq3DhiW1bFl4WiSg1xK7FsNrWZ2nkUXYGZG27WzPFKOKDoX//mZrvp6bZ8URJaaeSnn1bwwZVCfxIRXUb5paS+m8FtWu676l3NFpQjtEipF447SdyghAnBXMMxn45K69gITW7AyBv5Fl0bCE7+vzAJGR/RbEU2W+T31XCl1nJl8HULhx9ZCLpX1F25fcix6u/3qhl4RTt7Azv8+UliY880g9QyxB98qeKaFfmLMSOkk0LmyHsHvaEKRsnjiHfX3Du2UQOwSUFcMd8s80AqQeY0J/qr+kkGdmEcoHLy7+eAExLcBZxxe91AvOOwwNWizW/jIBWF0sFagS2ZFwY8ih9ViJcHNIRoVhMzhUEgndnPH/Vs4rilR1WiIpSQa0dlKl8BcY4EDQrMau6SXU16WblTNfXX0hJPgv+o6VKQUWi0K0vuUCxK0RdvczP0jl/D17KUxFds/FZu2xZSOSFVtQNZFdicCi5TAQwMwMP5ooeqw9WxkeiQtCUCMzOzCCMkzEHO/RovBFHoTyl8bxR6MNOZptpXvKazI0V+PnEGftf/BPE4FE+FQGylaTMZwP6nkcNZ8FS1Yjgo1ZysVin2KXNDkLrzYZGcA2F+k2w5LGZARmdVc7+fdOS5jqTafKcAaxQa6Mrur7TBC7L2KoSIgX0aNNuHXF96LU0ewUEPpHnCoRBiOBiG4CTRHKOHEG0Mxjd5ESO181NkuKZRqOcjuUH7FkNs9CSXKW1bwEejsnqNM3va81e/Rdawtrm0QDEoIvfB3dCksZSlga7atOVEKMR9oH9a+3P6lI6vZoeJViQVEFFfzTN6m9rAo6fBL+Cuz1jDsUkvHIrQBiiQLN8AcJA9V9mKz+fn9FamcirWwMi8qCSJZBVrPc9NFQuV0td7OZGxjzmQNuySV1RvabkqQcj98+wXC2tDliu6vQN8dhVt8w4H/+d4UvgsXj1TFq/EBKrU8
 dELfRCeG
 mqssebWAlNZ+hzMnLVwplDXyHwtvRDWX/i1z2+oyYg+kXRI+zFH1SLjqEWQg7GqvLW5ZLQqOJhe1IJOByfdjspA3w34eriBizYettDMk8zgLC07eIIVBrlXgQHy2tn4HUk9G/Lx9bETVRJbRi3ILfbYarBzRQhK/rzZqRZHpEc8I5ydw444if81T5yB+NfG4m5kqvQzJohc+4NoHnQQhG5n5Yvqv6fRzLYzymE0wRabNlngDknkfDhT6ZyL8rJHLZBDqecSiVdBRN8HOhwhKbHc++6AyaYcLskqaamcFMIPOOWWzaSPi/Q0CDMWr7alu0cYXjPFdfMy6J6JQcj3HqCbw9S8shy6Lgp0nmVWn1fpgjVnIDu/FNohjtoXx6VnCkXZKCK83c68QMTGlXHtBM75dHqQ2V/rmsqW/APx/zLKK89IYqulSnqGRHX0W9KCIW6VFUO1bFO+2oc3FJxp5/HKzwWgg7RLVv5IGF+P2dgqQTDAoNMavDVslWl/Ww0zRm/joM3IoC8ePyeL4iPhxJ+V9ZYnIhzstVzkvz4bOPQDDxQW9aSNrw/H9f4ZepO8AJrfnSiRNtB6/uoambFWiUeuR7VjSTI249++rsOYVrGyqiR1YkBImWK3IgozyvIhFc7B7m97nDd9cFqXckulSxTi3wtA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 2026-12-12, Jeff Layton wrote:
> I don't think you want a separate errseq_t for this.
>
> What we should do instead is just take a sample of the inode's errseq_t
> before doing the synchronous write and then check for errors vs. that
> sample after doing the writeback.

That's better, struct file stays as it is. I'll do that in v2.

I think the sample has to be advanced, though. If nobody has seen an older
error yet, errseq_sample() returns 0, and errseq_check() against 0 would fail
every synchronous write until somebody calls fsync(). With
errseq_check_and_advance() on the local sample, only the first one fails.
fsync() still returns the error, because f_wb_err has not moved.

> The main difficulty is that the vfs_fsync_range() call in
> generic_write_sync needs a mechanism to tell the ->fsync() op not to
> check_and_advance because you plan to do it yourself for that case.

Would a flag in the datasync argument be OK? It already reaches every
->fsync(), and the filesystems could pass it on to
file_write_and_wait_range() and file_check_and_advance_wb_err(), which have
about 35 callers. But many filesystems test datasync as a bool, so they
would have to mask the flag, or an O_SYNC write would turn into O_DSYNC
there. Or do you have something else in mind?

By the way, QEMU can hit this bug. Since 10.0, with aio=io_uring and
cache=writeback, it sends plain writes, RWF_DSYNC writes and fsync on the
same open file. When I made a plain write fail in writeback, the next
RWF_DSYNC write returned EIO, its retry worked, and the fsync returned 0.

Ding Feng

